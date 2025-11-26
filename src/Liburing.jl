module Liburing

# Include the generated bindings as API submodule
include("LiburingBindings.jl")
const API = LiburingBindings

# Make the JLL available
using .API: Liburing_jll

# Include high-level components
include("abstract.jl")
include("buffer.jl")
include("ring.jl")
include("file.jl")

# Export high-level API only
export Ring, File, PinnedBuffer, OperationContext, OperationRegistry
export get_sqe, submit!, wait_cqe, peek_cqe, seen!, set_user_data!, get_user_data
export prep_nop!, prep_read!, prep_write!, prep_openat!, prep_close!, prep_fsync!
export pread, pwrite, sync, is_completed, ring_ptr
export register!, unregister!, complete!, acquire!, release!, is_in_use, wait_for_completion!
export IOError, strerror

end
