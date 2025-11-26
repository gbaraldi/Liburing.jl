#!/usr/bin/env julia
using Liburing, Statistics, Printf

const WARMUP, ITERS = 3, 10

fmt_bytes(b) = b >= 1e6 ? @sprintf("%.1fMB", b/1e6) : b >= 1e3 ? @sprintf("%.1fKB", b/1e3) : @sprintf("%dB", b)

function bench(name::String, f::Function; warmup=WARMUP, iters=ITERS)
    for _ in 1:warmup; f(); end
    GC.gc()
    times = [@elapsed(f()) for _ in 1:iters]
    (name=name, mean=mean(times), std=std(times))
end

function cmp(u, j; bytes=nothing)
    @printf("  io_uring: %7.2fms", u.mean*1000)
    bytes !== nothing && @printf(" (%s/s)", fmt_bytes(bytes/u.mean))
    println()
    @printf("  Julia IO: %7.2fms", j.mean*1000)
    bytes !== nothing && @printf(" (%s/s)", fmt_bytes(bytes/j.mean))
    println()
    sp = j.mean / u.mean
    @printf("  %sSpeedup: %.2fx\e[0m\n", sp > 1 ? "\e[32m" : "\e[31m", sp)
end

function bench_write(sz, blk)
    println("\n=== Write: $(fmt_bytes(sz)), $(fmt_bytes(blk)) blocks ===")
    data, n = rand(UInt8, blk), sz ÷ blk
    
    u = bench("uring", function()
        ring = Ring(64)
        path = tempname()
        try
            file = open(ring, path; write=true, create=true)
            for _ in 1:n; write(file, data); end
            sync(file); close(file)
        finally
            rm(path, force=true)
        end
        close(ring)
    end)
    
    j = bench("julia", function()
        path = tempname()
        try
            io = Base.open(path, "w")
            for _ in 1:n; Base.write(io, data); end
            flush(io); Base.close(io)
        finally
            rm(path, force=true)
        end
    end)
    cmp(u, j; bytes=sz)
end

function bench_read(sz, blk)
    println("\n=== Read: $(fmt_bytes(sz)), $(fmt_bytes(blk)) blocks ===")
    path = tempname()
    Base.write(path, rand(UInt8, sz))
    n = sz ÷ blk
    
    try
        u = bench("uring", function()
            ring = Ring(64)
            file = open(ring, path; read=true)
            t = 0
            for _ in 1:n; t += length(read(file, blk)); end
            close(file); close(ring)
            t
        end)
        
        j = bench("julia", function()
            io = Base.open(path, "r")
            t = 0
            for _ in 1:n; t += length(Base.read(io, blk)); end
            Base.close(io)
            t
        end)
        cmp(u, j; bytes=sz)
    finally
        rm(path, force=true)
    end
end

function bench_latency()
    println("\n=== Latency (1000 × 64B) ===")
    path = tempname()
    Base.write(path, rand(UInt8, 4096))
    
    try
        ul = Float64[]
        ring = Ring(8)
        file = open(ring, path; read=true)
        for _ in 1:1000
            push!(ul, @elapsed pread(file, 64, 0))
        end
        close(file); close(ring)
        
        jl = Float64[]
        io = Base.open(path, "r")
        for _ in 1:1000
            push!(jl, @elapsed begin seek(io, 0); Base.read(io, 64) end)
        end
        Base.close(io)
        
        @printf("  io_uring: p50=%.1fμs p99=%.1fμs\n", quantile(ul,0.5)*1e6, quantile(ul,0.99)*1e6)
        @printf("  Julia IO: p50=%.1fμs p99=%.1fμs\n", quantile(jl,0.5)*1e6, quantile(jl,0.99)*1e6)
    finally
        rm(path, force=true)
    end
end

function main()
    println("╔════════════════════════════════════╗")
    println("║  Liburing.jl Benchmark Suite       ║")
    println("╚════════════════════════════════════╝")
    println("Julia $(VERSION)")
    
    bench_latency()
    bench_write(1_000_000, 4096)
    bench_read(1_000_000, 4096)
    bench_write(10_000_000, 65536)
    bench_read(10_000_000, 65536)
    
    println("\n=== Done ===")
end

main()
