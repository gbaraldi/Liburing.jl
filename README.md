# Liburing.jl

Julia bindings for Linux's `io_uring` - a high-performance asynchronous I/O interface.

## Quick Start

```julia
using Liburing

ring = Ring(64)
f = open(ring, "test.txt"; write=true, create=true)
write(f, "Hello from io_uring!\n")
sync(f)
close(f)

f = open(ring, "test.txt"; read=true)
println(String(read(f, 100)))
close(f)
close(ring)
```

## Bindings Generation

The bindings are auto-generated using Clang.jl:

```bash
cd gen
julia --project=. -e "using Pkg; Pkg.instantiate()"
julia --project=. generator.jl
```

## Requirements

- Linux kernel 5.1+
- Julia 1.10+

