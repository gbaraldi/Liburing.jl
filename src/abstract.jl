# Abstract types for completion-based IO backends

"""
    AbstractRing
Abstract base type for an I/O completion ring.
"""
abstract type AbstractRing end

"""
    AbstractFile
Abstract base type for a file handle managed by an I/O completion backend.
"""
abstract type AbstractFile <: IO end

"""
    AbstractOperation
Abstract base type for an in-flight I/O operation.
"""
abstract type AbstractOperation end

# Error handling
struct IOError <: Exception
    msg::String
    code::Int32
end

function Base.showerror(io::IO, e::IOError)
    print(io, "IOError: ", e.msg)
    if e.code != 0
        print(io, " (errno ", e.code, ": ", strerror(e.code), ")")
    end
end

# Get error string from errno
function strerror(errno::Integer)
    unsafe_string(ccall(:strerror, Cstring, (Cint,), Cint(errno)))
end

function check_error(ret::Integer, prefix::String="")
    if ret < 0
        throw(IOError(prefix, -ret))
    end
    ret
end

