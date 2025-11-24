using Clang.Generators
using Liburing_jll

cd(@__DIR__)

include_dir = normpath(Liburing_jll.artifact_dir, "include")
liburing_dir = joinpath(include_dir, "liburing")

options = load_options(joinpath(@__DIR__, "generator.toml"))

args = get_default_args()
push!(args, "-I$include_dir")
push!(args, "-I$liburing_dir")

headers = [joinpath(liburing_dir, "io_uring.h")]

ctx = create_context(headers, args, options)
build!(ctx)

# Post-process: fix forward declaration issue with __kernel_timespec
output_file = options["general"]["output_file_path"]
content = read(output_file, String)

# Move __kernel_timespec definition to right after __kernel_rwf_t
if occursin("mutable struct __kernel_timespec end", content) && 
   !occursin("const __kernel_rwf_t = Cint\n\n# Forward declaration for kernel types\nmutable struct __kernel_timespec end", content)
    # Remove the later definition
    content = replace(content, r"\nmutable struct __kernel_timespec end\n" => "\n")
    # Add it after __kernel_rwf_t
    content = replace(content, 
        "const __kernel_rwf_t = Cint\n" => 
        "const __kernel_rwf_t = Cint\n\n# Forward declaration for kernel types\nmutable struct __kernel_timespec end\n")
    write(output_file, content)
end

