# Buffer management for kernel-shared memory
# Ensures buffers are not GC'd while in use by the kernel

"""
    PinnedBuffer

A buffer that is pinned in memory and safe to share with the kernel.
The buffer is kept alive until explicitly released or the operation completes.
"""
mutable struct PinnedBuffer
    data::Vector{UInt8}
    refcount::Int

    function PinnedBuffer(size::Integer)
        new(Vector{UInt8}(undef, size), 1)
    end

    function PinnedBuffer(data::Vector{UInt8})
        new(data, 1)
    end
end

Base.pointer(buf::PinnedBuffer) = pointer(buf.data)
Base.length(buf::PinnedBuffer) = length(buf.data)
Base.sizeof(buf::PinnedBuffer) = sizeof(buf.data)

acquire!(buf::PinnedBuffer) = (buf.refcount += 1; buf)
release!(buf::PinnedBuffer) = (buf.refcount -= 1; @assert buf.refcount >= 0; buf)
is_in_use(buf::PinnedBuffer) = buf.refcount > 0

"""
    OperationContext

Context for an in-flight IO operation.
Keeps all resources alive until the operation completes.
"""
mutable struct OperationContext
    buffer::Union{PinnedBuffer, Nothing}
    user_data::UInt64
    result::Int32
    completed::Threads.Atomic{Bool}
    cond::Threads.Condition

    function OperationContext(user_data::UInt64, buffer::Union{PinnedBuffer, Nothing}=nothing)
        ctx = new(buffer, user_data, Int32(0), Threads.Atomic{Bool}(false), Threads.Condition())
        if buffer !== nothing
            acquire!(buffer)
        end
        ctx
    end
end

function complete!(ctx::OperationContext, result::Int32)
    ctx.result = result
    if ctx.buffer !== nothing
        release!(ctx.buffer)
    end
    ctx.completed[] = true
    lock(ctx.cond) do
        notify(ctx.cond)
    end
end

is_completed(ctx::OperationContext) = ctx.completed[]

function Base.wait(ctx::OperationContext)
    while !is_completed(ctx)
        lock(ctx.cond) do
            wait(ctx.cond)
        end
    end
    ctx.result
end

"""
    OperationRegistry

Registry of in-flight operations to prevent GC during kernel operations.
"""
mutable struct OperationRegistry
    operations::Dict{UInt64, OperationContext}
    lock::ReentrantLock
    next_id::UInt64

    OperationRegistry() = new(Dict{UInt64, OperationContext}(), ReentrantLock(), UInt64(1))
end

function register!(registry::OperationRegistry, buffer::Union{PinnedBuffer, Nothing}=nothing)
    lock(registry.lock) do
        id = registry.next_id
        registry.next_id += 1
        ctx = OperationContext(id, buffer)
        registry.operations[id] = ctx
        ctx
    end
end

function unregister!(registry::OperationRegistry, user_data::UInt64)
    lock(registry.lock) do
        delete!(registry.operations, user_data)
    end
end

function get_context(registry::OperationRegistry, user_data::UInt64)
    lock(registry.lock) do
        get(registry.operations, user_data, nothing)
    end
end

function complete!(registry::OperationRegistry, user_data::UInt64, result::Int32)
    ctx = get_context(registry, user_data)
    if ctx !== nothing
        complete!(ctx, result)
    end
end

