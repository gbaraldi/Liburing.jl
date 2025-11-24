# Liburing Bindings Generator

This directory contains the code generation scripts for creating Julia bindings to liburing using Clang.jl.

## Setup

First, set up the generator environment:

```julia
cd gen
julia --project=. -e "using Pkg; Pkg.instantiate()"
```

## Usage

To regenerate the bindings, run:

```julia
cd gen
julia --project=. generator.jl
```

This will:
1. Parse the liburing C headers from the Liburing_jll package
2. Generate Julia bindings in `../src/LiburingBindings.jl`

## Requirements

- Julia 1.10 or later
- Clang.jl (installed via `Pkg.instantiate()`)

