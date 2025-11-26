using Clang.Generators
using Liburing_jll

cd(@__DIR__)

include_dir = normpath(Liburing_jll.artifact_dir, "include")
liburing_dir = joinpath(include_dir, "liburing")

options = load_options(joinpath(@__DIR__, "generator.toml"))

args = get_default_args()
push!(args, "-I$include_dir")
push!(args, "-I$liburing_dir")

# Use the main liburing.h which has both structs AND functions
headers = [joinpath(include_dir, "liburing.h")]

ctx = create_context(headers, args, options)
build!(ctx)

# Post-process: fix issues in generated bindings
output_file = options["general"]["output_file_path"]
content = read(output_file, String)

# 1. Move __kernel_timespec definition to right after __kernel_rwf_t
if occursin("mutable struct __kernel_timespec end", content) && 
   !occursin("const __kernel_rwf_t = Cint\n\n# Forward declaration for kernel types\nmutable struct __kernel_timespec end", content)
    content = replace(content, r"\nmutable struct __kernel_timespec end\n" => "\n")
    content = replace(content, 
        "const __kernel_rwf_t = Cint\n" => 
        "const __kernel_rwf_t = Cint\n\n# Forward declaration for kernel types\nmutable struct __kernel_timespec end\n")
end

# 2. Remove _IO macro usage (Linux ioctl macro not available in Julia)
content = replace(content, r"const BLOCK_URING_CMD_DISCARD = _IO\([^)]+\)\n" => "# const BLOCK_URING_CMD_DISCARD - removed (requires _IO macro)\n")

# 3. Fix __u64(-1) which can't convert negative to unsigned
content = replace(content, "__u64(-1)" => "typemax(UInt64)")

write(output_file, content)

