using Liburing
using Test
using Libdl

@testset "Liburing.jl" begin
    @testset "Types" begin
        # Test that basic types are available
        @test io_uring_sqe isa Type
        @test io_uring_cqe isa Type
        @test io_uring_params isa Type
        @test io_uring_op isa Type
        @test io_uring_sqe_flags_bit isa Type
    end
    
    @testset "Struct Creation" begin
        # Test creating a CQE struct with default values
        cqe = io_uring_cqe(0, 0, 0, C_NULL)
        @test cqe isa io_uring_cqe
        @test cqe.user_data == 0
        @test cqe.res == 0
        @test cqe.flags == 0
        
        # Test creating an SQE (it's a special opaque struct with 64-byte data)
        sqe = io_uring_sqe(ntuple(_ -> UInt8(0), 64))
        @test sqe isa io_uring_sqe
        
        # Test that params type exists (construction requires internal types)
        @test io_uring_params isa Type
    end
    
    @testset "Enum Types" begin
        # Test that enum types work
        @test io_uring_op(0) isa io_uring_op
        @test io_uring_op(1) isa io_uring_op
        @test io_uring_op(2) isa io_uring_op
        
        # Test SQE flags enum
        @test io_uring_sqe_flags_bit(0) isa io_uring_sqe_flags_bit
        @test io_uring_sqe_flags_bit(1) isa io_uring_sqe_flags_bit
        
        # Test register op enum
        @test io_uring_register_op(0) isa io_uring_register_op
    end
    
    @testset "Library Loading" begin
        # Test that the JLL package is available
        @test Liburing_jll isa Module
        
        # Test that we can access the artifact directory
        artifact_dir = Liburing_jll.artifact_dir
        @test artifact_dir isa String
        @test length(artifact_dir) > 0
        @test isdir(artifact_dir)
        
        # Test that headers are available
        include_dir = joinpath(artifact_dir, "include", "liburing")
        @test isdir(include_dir)
        @test isfile(joinpath(include_dir, "io_uring.h"))
    end
    
    @testset "Struct Field Access" begin
        # Test accessing CQE fields
        cqe = io_uring_cqe(123, 456, 789, C_NULL)
        @test cqe.user_data == 123
        @test cqe.res == 456
        @test cqe.flags == 789
        
        # Test that SQE has the expected structure (opaque, but we can check it exists)
        sqe = io_uring_sqe(ntuple(_ -> UInt8(0), 64))
        @test sqe isa io_uring_sqe
        # SQE is opaque, so we can't directly access fields, but we can verify the type
    end
    
    @testset "Type Information" begin
        # Test that we can get information about types
        @test fieldnames(io_uring_cqe) == (:user_data, :res, :flags, :big_cqe)
        @test fieldnames(io_uring_params) == (:sq_entries, :cq_entries, :flags, :sq_thread_cpu, 
                                               :sq_thread_idle, :features, :wq_fd, :resv, 
                                               :sq_off, :cq_off)
    end
    
    @testset "File Operations" begin
        # Test opening a file and writing to it using liburing
        lib = dlopen(Liburing_jll.liburing_path)
        @test lib != C_NULL
        
        # Define io_uring as an opaque type - we need to allocate space for it
        # The io_uring struct is typically around 200-300 bytes, but we'll allocate more to be safe
        ring_size = 512  # Allocate enough space for io_uring struct
        ring_mem = Vector{UInt8}(undef, ring_size)
        ring = pointer(ring_mem)
        
        # Initialize io_uring with queue depth of 8
        # int io_uring_queue_init(unsigned entries, struct io_uring *ring, unsigned flags)
        ret = ccall(
            dlsym(lib, :io_uring_queue_init),
            Cint,
            (Cuint, Ptr{Cvoid}, Cuint),
            Cuint(8),
            ring,
            Cuint(0)
        )
        
        if ret == 0
            @test ring != C_NULL
            
            # Create a temporary file
            test_file = tempname()
            
            try
                # Open file using standard open() first (simpler for testing)
                # O_WRONLY = 1, O_CREAT = 64, O_TRUNC = 512
                fd = ccall(:open, Cint, (Cstring, Cint, Cuint), test_file, 577, 0o644)
                @test fd >= 0
                
                if fd >= 0
                    try
                        # Prepare data to write
                        data = b"Hello from io_uring!\n"
                        data_ptr = pointer(data)
                        data_len = length(data)
                        
                        # Get a submission queue entry
                        sqe = ccall(
                            dlsym(lib, :io_uring_get_sqe),
                            Ptr{io_uring_sqe},
                            (Ptr{Cvoid},),
                            ring
                        )
                        @test sqe != C_NULL
                        
                        if sqe != C_NULL
                            # Prepare write operation
                            # io_uring_prep_write(sqe, fd, buf, nbytes, offset)
                            ccall(
                                dlsym(lib, :io_uring_prep_write),
                                Cvoid,
                                (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, Culonglong),
                                sqe,
                                fd,
                                data_ptr,
                                Cuint(data_len),
                                Culonglong(0)
                            )
                            
                            # Set user data to identify this operation
                            user_data = Ref{UInt64}(0x12345678)
                            ccall(
                                dlsym(lib, :io_uring_sqe_set_data),
                                Cvoid,
                                (Ptr{io_uring_sqe}, Ptr{Cvoid}),
                                sqe,
                                pointer_from_objref(user_data)
                            )
                            
                            # Submit the operation
                            ret = ccall(
                                dlsym(lib, :io_uring_submit),
                                Cint,
                                (Ptr{Cvoid},),
                                ring
                            )
                            @test ret >= 0
                            
                            if ret >= 0
                                # Wait for completion
                                cqe_ptr = Ref{Ptr{io_uring_cqe}}(C_NULL)
                                ret = ccall(
                                    dlsym(lib, :io_uring_wait_cqe),
                                    Cint,
                                    (Ptr{Cvoid}, Ptr{Ptr{io_uring_cqe}}),
                                    ring,
                                    cqe_ptr
                                )
                                @test ret == 0
                                
                                if ret == 0
                                    cqe = unsafe_load(cqe_ptr[])
                                    @test cqe.res >= 0  # res should be number of bytes written or error code
                                    
                                    # Mark completion as seen
                                    ccall(
                                        dlsym(lib, :io_uring_cqe_seen),
                                        Cvoid,
                                        (Ptr{Cvoid}, Ptr{io_uring_cqe}),
                                        ring,
                                        cqe_ptr[]
                                    )
                                    
                                    # Verify file was written
                                    if cqe.res > 0
                                        written_data = read(test_file)
                                        @test written_data == data
                                        @test length(written_data) == data_len
                                    end
                                end
                            end
                        end
                    finally
                        # Close file
                        ccall(:close, Cint, (Cint,), fd)
                    end
                end
            finally
                # Clean up test file
                isfile(test_file) && rm(test_file)
                
                # Clean up io_uring (only if initialization succeeded)
                if ret == 0
                    ccall(
                        dlsym(lib, :io_uring_queue_exit),
                        Cvoid,
                        (Ptr{Cvoid},),
                        ring
                    )
                end
            end
        else
            @warn "io_uring_queue_init failed, skipping file operations test"
        end
        
        dlclose(lib)
    end
end
