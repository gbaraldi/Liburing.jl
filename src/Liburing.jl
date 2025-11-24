module Liburing

# Include the generated bindings
include("LiburingBindings.jl")

# Re-export the bindings module's exports
using .LiburingBindings
import .LiburingBindings: Liburing_jll

# Re-export all symbols that start with io_uring (exported by LiburingBindings)
for name in names(LiburingBindings; all=false)
    if startswith(string(name), "io_uring") || name === :Liburing_jll
        @eval export $name
    end
end

end
