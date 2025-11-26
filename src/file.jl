# File operations using io_uring

const O_RDONLY    = Cint(0x0000)
const O_WRONLY    = Cint(0x0001)
const O_RDWR      = Cint(0x0002)
const O_CREAT     = Cint(0x0040)
const O_EXCL      = Cint(0x0080)
const O_TRUNC     = Cint(0x0200)
const O_APPEND    = Cint(0x0400)
const O_NONBLOCK  = Cint(0x0800)
const O_CLOEXEC   = Cint(0x80000)
const AT_FDCWD    = Cint(-100)
const DEFAULT_MODE = Cuint(0o644)

mutable struct File <: AbstractFile
    fd::Cint
    ring::Ring
    path::String
    position::Int64
    isopen::Bool
    pending_buffers::Set{PinnedBuffer}
    lock::ReentrantLock

    function File(fd::Integer, ring::Ring, path::String)
        f = new(Cint(fd), ring, path, Int64(0), true, Set{PinnedBuffer}(), ReentrantLock())
        finalizer(close, f)
        f
    end
end

Base.isopen(f::File) = f.isopen
Base.fd(f::File) = f.fd
Base.show(io::IO, f::File) = print(io, "File(\"$(f.path)\", fd=$(f.fd), $(isopen(f) ? "open" : "closed"))")

function Base.open(ring::Ring, path::AbstractString;
                   read::Bool=true, write::Bool=false, create::Bool=false,
                   truncate::Bool=false, append::Bool=false, mode::Integer=DEFAULT_MODE)
    @assert isopen(ring) "Ring is closed"

    flags = read && write ? O_RDWR : write ? O_WRONLY : O_RDONLY
    create && (flags |= O_CREAT)
    truncate && (flags |= O_TRUNC)
    append && (flags |= O_APPEND)
    flags |= O_CLOEXEC

    path_bytes = Vector{UInt8}(path * "\0")
    path_buf = PinnedBuffer(path_bytes)
    ctx = register!(ring.registry, path_buf)

    sqe = get_sqe(ring)
    sqe == C_NULL && (unregister!(ring.registry, ctx.user_data); throw(IOError("Submission queue full", 0)))

    prep_openat!(ring, sqe, AT_FDCWD, pointer(path_buf), flags, mode)
    set_user_data!(ring, sqe, ctx.user_data)

    submit!(ring)
    result = wait_for_completion!(ring, ctx)
    unregister!(ring.registry, ctx.user_data)

    result < 0 && throw(IOError("Failed to open '$path'", -result))
    File(result, ring, String(path))
end

function Base.close(file::File)
    !file.isopen && return
    file.isopen = false

    while !isempty(file.pending_buffers)
        yield()
    end

    ctx = register!(file.ring.registry, nothing)
    sqe = get_sqe(file.ring)
    if sqe == C_NULL
        unregister!(file.ring.registry, ctx.user_data)
        ccall(:close, Cint, (Cint,), file.fd)
        return
    end

    prep_close!(file.ring, sqe, file.fd)
    set_user_data!(file.ring, sqe, ctx.user_data)
    submit!(file.ring)
    result = wait_for_completion!(file.ring, ctx)
    unregister!(file.ring.registry, ctx.user_data)
    result < 0 && @warn "Failed to close file" path=file.path error=strerror(-result)
    nothing
end

function Base.read(file::File, nbytes::Integer; offset::Integer=-1)
    @assert isopen(file) "File is closed"

    actual_offset = offset < 0 ? lock(() -> file.position, file.lock) : offset
    buf = PinnedBuffer(nbytes)
    push!(file.pending_buffers, buf)

    try
        ctx = register!(file.ring.registry, buf)
        sqe = get_sqe(file.ring)
        sqe == C_NULL && (unregister!(file.ring.registry, ctx.user_data); throw(IOError("Submission queue full", 0)))

        prep_read!(file.ring, sqe, file.fd, pointer(buf), nbytes, actual_offset)
        set_user_data!(file.ring, sqe, ctx.user_data)
        submit!(file.ring)
        result = wait_for_completion!(file.ring, ctx)
        unregister!(file.ring.registry, ctx.user_data)

        result < 0 && throw(IOError("Read failed", -result))
        if offset < 0
            lock(file.lock) do
                file.position += result
            end
        end
        return copy(buf.data[1:result])
    finally
        delete!(file.pending_buffers, buf)
    end
end

function Base.write(file::File, data::Vector{UInt8}; offset::Integer=-1)
    @assert isopen(file) "File is closed"

    actual_offset = offset < 0 ? lock(() -> file.position, file.lock) : offset
    buf = PinnedBuffer(Vector{UInt8}(data))
    push!(file.pending_buffers, buf)

    try
        ctx = register!(file.ring.registry, buf)
        sqe = get_sqe(file.ring)
        sqe == C_NULL && (unregister!(file.ring.registry, ctx.user_data); throw(IOError("Submission queue full", 0)))

        prep_write!(file.ring, sqe, file.fd, pointer(buf), length(buf), actual_offset)
        set_user_data!(file.ring, sqe, ctx.user_data)
        submit!(file.ring)
        result = wait_for_completion!(file.ring, ctx)
        unregister!(file.ring.registry, ctx.user_data)

        result < 0 && throw(IOError("Write failed", -result))
        if offset < 0
            lock(file.lock) do
                file.position += result
            end
        end
        Int(result)
    finally
        delete!(file.pending_buffers, buf)
    end
end

Base.write(file::File, data::String; offset::Integer=-1) = write(file, Vector{UInt8}(codeunits(data)); offset=offset)
Base.write(file::File, data::SubString{String}; offset::Integer=-1) = write(file, Vector{UInt8}(codeunits(data)); offset=offset)
pread(file::File, nbytes::Integer, offset::Integer) = read(file, nbytes; offset=offset)
pwrite(file::File, data::AbstractVector{UInt8}, offset::Integer) = write(file, data; offset=offset)

function sync(file::File)
    @assert isopen(file) "File is closed"
    ctx = register!(file.ring.registry, nothing)
    sqe = get_sqe(file.ring)
    sqe == C_NULL && (unregister!(file.ring.registry, ctx.user_data); throw(IOError("Submission queue full", 0)))

    prep_fsync!(file.ring, sqe, file.fd)
    set_user_data!(file.ring, sqe, ctx.user_data)
    submit!(file.ring)
    result = wait_for_completion!(file.ring, ctx)
    unregister!(file.ring.registry, ctx.user_data)
    result < 0 && throw(IOError("Fsync failed", -result))
    nothing
end

function Base.seek(file::File, pos::Integer)
    @assert isopen(file)
    lock(file.lock) do
        file.position = pos
    end
    file
end

Base.position(file::File) = lock(file.lock) do; file.position; end

function Base.filesize(file::File)
    stat_buf = Vector{UInt8}(undef, 144)
    ret = ccall(:fstat, Cint, (Cint, Ptr{Cvoid}), file.fd, pointer(stat_buf))
    ret < 0 && throw(IOError("fstat failed", ccall(:__errno_location, Ptr{Cint}, ()) |> unsafe_load))
    unsafe_load(Ptr{Int64}(pointer(stat_buf) + 48))
end

Base.seekend(file::File) = seek(file, filesize(file))
