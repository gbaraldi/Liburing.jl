# io_uring Ring wrapper with Julia scheduler integration

using .LiburingBindings: io_uring, io_uring_sqe, io_uring_cqe,
    io_uring_queue_init, io_uring_queue_exit,
    io_uring_get_sqe, io_uring_submit, io_uring_wait_cqe, io_uring_peek_cqe,
    io_uring_cqe_seen, io_uring_sqe_set_data64, io_uring_cqe_get_data64,
    io_uring_prep_nop, io_uring_prep_read, io_uring_prep_write,
    io_uring_prep_openat, io_uring_prep_close, io_uring_prep_fsync

"""
    Ring

High-level wrapper around io_uring.
Manages the ring lifecycle and integrates with Julia's scheduler.
"""
mutable struct Ring <: AbstractRing
    ring_mem::Vector{UInt8}
    registry::OperationRegistry
    sq_lock::ReentrantLock
    closed::Bool
    completion_task::Union{Task, Nothing}
    stop_flag::Ref{Bool}
    
    function Ring(entries::Integer=256; flags::UInt32=UInt32(0))
        ring_mem = zeros(UInt8, sizeof(io_uring))
        ring_ptr = pointer(ring_mem)
        
        ret = io_uring_queue_init(Cuint(entries), Ptr{io_uring}(ring_ptr), flags)
        
        if ret < 0
            throw(IOError("Failed to initialize io_uring", -ret))
        end
        
        obj = new(ring_mem, OperationRegistry(), ReentrantLock(), false, nothing, Ref(false))
        finalizer(close, obj)
        obj
    end
end

ring_ptr(r::Ring) = Ptr{io_uring}(pointer(r.ring_mem))

Base.isopen(ring::Ring) = !ring.closed

function Base.close(ring::Ring)
    if ring.closed
        return
    end
    ring.closed = true
    
    if ring.completion_task !== nothing
        ring.stop_flag[] = true
        try
            sqe = get_sqe(ring)
            if sqe != C_NULL
                prep_nop!(ring, sqe)
                submit!(ring)
            end
        catch
        end
    end
    
    io_uring_queue_exit(ring_ptr(ring))
    nothing
end

function get_sqe(ring::Ring)
    @assert isopen(ring) "Ring is closed"
    lock(ring.sq_lock) do
        io_uring_get_sqe(ring_ptr(ring))
    end
end

function submit!(ring::Ring)
    @assert isopen(ring) "Ring is closed"
    ret = io_uring_submit(ring_ptr(ring))
    check_error(ret, "io_uring_submit failed")
end

function wait_cqe(ring::Ring)
    @assert isopen(ring) "Ring is closed"
    cqe_ptr = Ref{Ptr{io_uring_cqe}}(C_NULL)
    ret = GC.@preserve cqe_ptr io_uring_wait_cqe(ring_ptr(ring), cqe_ptr)
    check_error(ret, "io_uring_wait_cqe failed")
    cqe_ptr[]
end

function peek_cqe(ring::Ring)
    @assert isopen(ring) "Ring is closed"
    cqe_ptr = Ref{Ptr{io_uring_cqe}}(C_NULL)
    ret = GC.@preserve cqe_ptr io_uring_peek_cqe(ring_ptr(ring), cqe_ptr)
    if ret == -11  # EAGAIN
        return nothing
    end
    check_error(ret, "io_uring_peek_cqe failed")
    cqe_ptr[]
end

function seen!(ring::Ring, cqe::Ptr{io_uring_cqe})
    @assert isopen(ring) "Ring is closed"
    io_uring_cqe_seen(ring_ptr(ring), cqe)
end

set_user_data!(ring::Ring, sqe::Ptr{io_uring_sqe}, data::UInt64) = io_uring_sqe_set_data64(sqe, data)
get_user_data(ring::Ring, cqe::Ptr{io_uring_cqe}) = io_uring_cqe_get_data64(cqe)

prep_nop!(ring::Ring, sqe::Ptr{io_uring_sqe}) = io_uring_prep_nop(sqe)
prep_read!(ring::Ring, sqe::Ptr{io_uring_sqe}, fd::Integer, buf::Ptr, nbytes::Integer, offset::Integer) = 
    io_uring_prep_read(sqe, Cint(fd), buf, Cuint(nbytes), UInt64(offset))
prep_write!(ring::Ring, sqe::Ptr{io_uring_sqe}, fd::Integer, buf::Ptr, nbytes::Integer, offset::Integer) = 
    io_uring_prep_write(sqe, Cint(fd), buf, Cuint(nbytes), UInt64(offset))
prep_openat!(ring::Ring, sqe::Ptr{io_uring_sqe}, dfd::Integer, path::Ptr{UInt8}, flags::Integer, mode::Integer) = 
    io_uring_prep_openat(sqe, Cint(dfd), path, Cint(flags), Cuint(mode))
prep_close!(ring::Ring, sqe::Ptr{io_uring_sqe}, fd::Integer) = io_uring_prep_close(sqe, Cint(fd))
prep_fsync!(ring::Ring, sqe::Ptr{io_uring_sqe}, fd::Integer, flags::Integer=0) = 
    io_uring_prep_fsync(sqe, Cint(fd), Cuint(flags))

function process_completions!(ring::Ring)
    count = 0
    while true
        cqe = peek_cqe(ring)
        cqe === nothing && break
        
        cqe_data = unsafe_load(cqe)
        user_data = get_user_data(ring, cqe)
        complete!(ring.registry, user_data, cqe_data.res)
        seen!(ring, cqe)
        count += 1
    end
    count
end

function wait_for_completion!(ring::Ring, ctx::OperationContext)
    while !is_completed(ctx)
        cqe = wait_cqe(ring)
        cqe_data = unsafe_load(cqe)
        current_user_data = get_user_data(ring, cqe)
        complete!(ring.registry, current_user_data, cqe_data.res)
        seen!(ring, cqe)
        process_completions!(ring)
    end
    ctx.result
end

function start_completion_task!(ring::Ring)
    if ring.completion_task !== nothing
        return ring.completion_task
    end
    
    ring.stop_flag[] = false
    ring.completion_task = @task begin
        while !ring.stop_flag[] && isopen(ring)
            try
                cqe = wait_cqe(ring)
                cqe_data = unsafe_load(cqe)
                user_data = get_user_data(ring, cqe)
                complete!(ring.registry, user_data, cqe_data.res)
                seen!(ring, cqe)
                process_completions!(ring)
            catch e
                ring.stop_flag[] || @error "Error in completion task" exception=(e, catch_backtrace())
            end
            yield()
        end
    end
    
    schedule(ring.completion_task)
    ring.completion_task
end

