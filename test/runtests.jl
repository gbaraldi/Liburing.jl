using Liburing
using Test

const DEFAULT_TIMEOUT = 5.0

function with_timeout(f::Function, timeout::Float64=DEFAULT_TIMEOUT)
    result_ch = Channel{Any}(1)
    task = Threads.@spawn begin
        try
            put!(result_ch, (:ok, f()))
        catch e
            put!(result_ch, (:error, e, catch_backtrace()))
        end
    end
    
    timer = Timer(timeout)
    @async begin
        wait(timer)
        isready(result_ch) || put!(result_ch, (:timeout,))
    end
    
    status, args... = take!(result_ch)
    close(timer)
    
    if status === :timeout
        error("Test timed out after $(timeout) seconds")
    elseif status === :error
        throw(args[1])
    end
    args[1]
end

macro timeout(timeout_secs, expr)
    quote
        with_timeout($timeout_secs) do
            $(esc(expr))
        end
    end
end

@testset "Liburing.jl" begin
    @testset "Low-level Types (via API)" begin
        @test Liburing.API.io_uring_sqe isa Type
        @test Liburing.API.io_uring_cqe isa Type
        @test Liburing.API.io_uring_params isa Type
    end
    
    @testset "Ring Creation" begin
        ring = Ring(8)
        @test ring isa Ring
        @test isopen(ring)
        close(ring)
        @test !isopen(ring)
    end
    
    @testset "NOP Operation" begin
        @timeout 5.0 begin
            ring = Ring(8)
            try
                sqe = get_sqe(ring)
                @test sqe != C_NULL
                prep_nop!(ring, sqe)
                ctx = register!(ring.registry)
                set_user_data!(ring, sqe, ctx.user_data)
                @test submit!(ring) == 1
                @test wait_for_completion!(ring, ctx) == 0
                unregister!(ring.registry, ctx.user_data)
            finally
                close(ring)
            end
        end
    end
    
    @testset "File Operations" begin
        @testset "Write and Read" begin
            @timeout 10.0 begin
                ring = Ring(8)
                test_file = tempname()
                try
                    f = open(ring, test_file; write=true, create=true)
                    @test isopen(f)
                    data = "Hello from io_uring!\n"
                    @test write(f, data) == length(data)
                    close(f)
                    @test !isopen(f)
                    
                    f2 = open(ring, test_file; read=true)
                    @test String(read(f2, 100)) == data
                    close(f2)
                finally
                    rm(test_file, force=true)
                    close(ring)
                end
            end
        end
        
        @testset "Positioned I/O" begin
            @timeout 10.0 begin
                ring = Ring(8)
                test_file = tempname()
                try
                    f = open(ring, test_file; read=true, write=true, create=true)
                    pwrite(f, Vector{UInt8}("AAAA"), 0)
                    pwrite(f, Vector{UInt8}("BBBB"), 4)
                    pwrite(f, Vector{UInt8}("CCCC"), 8)
                    @test String(pread(f, 4, 0)) == "AAAA"
                    @test String(pread(f, 4, 4)) == "BBBB"
                    @test String(pread(f, 4, 8)) == "CCCC"
                    close(f)
                finally
                    rm(test_file, force=true)
                    close(ring)
                end
            end
        end
        
        @testset "Sequential I/O" begin
            @timeout 10.0 begin
                ring = Ring(8)
                test_file = tempname()
                try
                    f = open(ring, test_file; read=true, write=true, create=true)
                    write(f, "Line 1\n")
                    write(f, "Line 2\n")
                    write(f, "Line 3\n")
                    @test position(f) == 21
                    seek(f, 0)
                    @test String(read(f, 100)) == "Line 1\nLine 2\nLine 3\n"
                    close(f)
                finally
                    rm(test_file, force=true)
                    close(ring)
                end
            end
        end
        
        @testset "File Size" begin
            @timeout 10.0 begin
                ring = Ring(8)
                test_file = tempname()
                try
                    f = open(ring, test_file; read=true, write=true, create=true)
                    write(f, "0123456789")
                    @test filesize(f) == 10
                    seek(f, 5)
                    @test String(read(f, 10)) == "56789"
                    close(f)
                finally
                    rm(test_file, force=true)
                    close(ring)
                end
            end
        end
    end
    
    @testset "Buffer Management" begin
        buf = PinnedBuffer(100)
        @test length(buf) == 100
        acquire!(buf)
        @test is_in_use(buf)
        release!(buf)
        release!(buf)
        @test !is_in_use(buf)
    end
    
    @testset "Operation Registry" begin
        registry = OperationRegistry()
        ctx1 = register!(registry)
        ctx2 = register!(registry)
        @test ctx1.user_data != ctx2.user_data
        @test !is_completed(ctx1)
        complete!(ctx1, Int32(42))
        @test is_completed(ctx1)
        @test ctx1.result == 42
        unregister!(registry, ctx1.user_data)
        unregister!(registry, ctx2.user_data)
    end
    
    @testset "Multiple Operations" begin
        @timeout 10.0 begin
            ring = Ring(16)
            test_file = tempname()
            try
                Base.write(test_file, "AAAABBBBCCCCDDDD")
                f = open(ring, test_file; read=true)
                
                bufs = [PinnedBuffer(4) for _ in 1:4]
                ctxs = OperationContext[]
                
                for (i, buf) in enumerate(bufs)
                    sqe = get_sqe(ring)
                    ctx = register!(ring.registry, buf)
                    push!(ctxs, ctx)
                    prep_read!(ring, sqe, f.fd, pointer(buf), 4, (i-1)*4)
                    set_user_data!(ring, sqe, ctx.user_data)
                end
                
                @test submit!(ring) == 4
                
                for ctx in ctxs
                    @test wait_for_completion!(ring, ctx) == 4
                    unregister!(ring.registry, ctx.user_data)
                end
                
                @test String(bufs[1].data) == "AAAA"
                @test String(bufs[2].data) == "BBBB"
                @test String(bufs[3].data) == "CCCC"
                @test String(bufs[4].data) == "DDDD"
                
                close(f)
            finally
                rm(test_file, force=true)
                close(ring)
            end
        end
    end
    
    @testset "Error Handling" begin
        ring = Ring(8)
        try
            @test_throws IOError open(ring, "/nonexistent/path/file.txt"; read=true)
        finally
            close(ring)
        end
    end
end

