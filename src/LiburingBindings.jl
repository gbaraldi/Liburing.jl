module LiburingBindings

using Liburing_jll
export Liburing_jll

using CEnum: CEnum, @cenum

const __u8 = Cuchar

const __u16 = Cushort

const __s32 = Cint

const __u32 = Cuint

const __u64 = Culonglong

const __kernel_rwf_t = Cint

# Forward declaration for kernel types
mutable struct __kernel_timespec end

struct io_uring_sqe
    data::NTuple{64, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_sqe}, f::Symbol)
    f === :opcode && return Ptr{__u8}(x + 0)
    f === :flags && return Ptr{__u8}(x + 1)
    f === :ioprio && return Ptr{__u16}(x + 2)
    f === :fd && return Ptr{__s32}(x + 4)
    f === :off && return Ptr{__u64}(x + 8)
    f === :addr2 && return Ptr{__u64}(x + 8)
    f === :cmd_op && return Ptr{__u32}(x + 8)
    f === :__pad1 && return Ptr{__u32}(x + 12)
    f === :addr && return Ptr{__u64}(x + 16)
    f === :splice_off_in && return Ptr{__u64}(x + 16)
    f === :level && return Ptr{__u32}(x + 16)
    f === :optname && return Ptr{__u32}(x + 20)
    f === :len && return Ptr{__u32}(x + 24)
    f === :rw_flags && return Ptr{__kernel_rwf_t}(x + 28)
    f === :fsync_flags && return Ptr{__u32}(x + 28)
    f === :poll_events && return Ptr{__u16}(x + 28)
    f === :poll32_events && return Ptr{__u32}(x + 28)
    f === :sync_range_flags && return Ptr{__u32}(x + 28)
    f === :msg_flags && return Ptr{__u32}(x + 28)
    f === :timeout_flags && return Ptr{__u32}(x + 28)
    f === :accept_flags && return Ptr{__u32}(x + 28)
    f === :cancel_flags && return Ptr{__u32}(x + 28)
    f === :open_flags && return Ptr{__u32}(x + 28)
    f === :statx_flags && return Ptr{__u32}(x + 28)
    f === :fadvise_advice && return Ptr{__u32}(x + 28)
    f === :splice_flags && return Ptr{__u32}(x + 28)
    f === :rename_flags && return Ptr{__u32}(x + 28)
    f === :unlink_flags && return Ptr{__u32}(x + 28)
    f === :hardlink_flags && return Ptr{__u32}(x + 28)
    f === :xattr_flags && return Ptr{__u32}(x + 28)
    f === :msg_ring_flags && return Ptr{__u32}(x + 28)
    f === :uring_cmd_flags && return Ptr{__u32}(x + 28)
    f === :waitid_flags && return Ptr{__u32}(x + 28)
    f === :futex_flags && return Ptr{__u32}(x + 28)
    f === :install_fd_flags && return Ptr{__u32}(x + 28)
    f === :nop_flags && return Ptr{__u32}(x + 28)
    f === :user_data && return Ptr{__u64}(x + 32)
    f === :buf_index && return Ptr{__u16}(x + 40)
    f === :buf_group && return Ptr{__u16}(x + 40)
    f === :personality && return Ptr{__u16}(x + 42)
    f === :splice_fd_in && return Ptr{__s32}(x + 44)
    f === :file_index && return Ptr{__u32}(x + 44)
    f === :optlen && return Ptr{__u32}(x + 44)
    f === :addr_len && return Ptr{__u16}(x + 44)
    f === :__pad3 && return Ptr{NTuple{1, __u16}}(x + 46)
    f === :addr3 && return Ptr{__u64}(x + 48)
    f === :__pad2 && return Ptr{NTuple{1, __u64}}(x + 56)
    f === :optval && return Ptr{__u64}(x + 48)
    f === :cmd && return Ptr{NTuple{0, __u8}}(x + 48)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_sqe, f::Symbol)
    r = Ref{io_uring_sqe}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_sqe}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_sqe}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_sqe, private::Bool = false)
    (:opcode, :flags, :ioprio, :fd, :off, :addr2, :cmd_op, :__pad1, :addr, :splice_off_in, :level, :optname, :len, :rw_flags, :fsync_flags, :poll_events, :poll32_events, :sync_range_flags, :msg_flags, :timeout_flags, :accept_flags, :cancel_flags, :open_flags, :statx_flags, :fadvise_advice, :splice_flags, :rename_flags, :unlink_flags, :hardlink_flags, :xattr_flags, :msg_ring_flags, :uring_cmd_flags, :waitid_flags, :futex_flags, :install_fd_flags, :nop_flags, :user_data, :buf_index, :buf_group, :personality, :splice_fd_in, :file_index, :optlen, :addr_len, :__pad3, :addr3, :__pad2, :optval, :cmd, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

@cenum io_uring_sqe_flags_bit::UInt32 begin
    IOSQE_FIXED_FILE_BIT = 0
    IOSQE_IO_DRAIN_BIT = 1
    IOSQE_IO_LINK_BIT = 2
    IOSQE_IO_HARDLINK_BIT = 3
    IOSQE_ASYNC_BIT = 4
    IOSQE_BUFFER_SELECT_BIT = 5
    IOSQE_CQE_SKIP_SUCCESS_BIT = 6
end

@cenum io_uring_op::UInt32 begin
    IORING_OP_NOP = 0
    IORING_OP_READV = 1
    IORING_OP_WRITEV = 2
    IORING_OP_FSYNC = 3
    IORING_OP_READ_FIXED = 4
    IORING_OP_WRITE_FIXED = 5
    IORING_OP_POLL_ADD = 6
    IORING_OP_POLL_REMOVE = 7
    IORING_OP_SYNC_FILE_RANGE = 8
    IORING_OP_SENDMSG = 9
    IORING_OP_RECVMSG = 10
    IORING_OP_TIMEOUT = 11
    IORING_OP_TIMEOUT_REMOVE = 12
    IORING_OP_ACCEPT = 13
    IORING_OP_ASYNC_CANCEL = 14
    IORING_OP_LINK_TIMEOUT = 15
    IORING_OP_CONNECT = 16
    IORING_OP_FALLOCATE = 17
    IORING_OP_OPENAT = 18
    IORING_OP_CLOSE = 19
    IORING_OP_FILES_UPDATE = 20
    IORING_OP_STATX = 21
    IORING_OP_READ = 22
    IORING_OP_WRITE = 23
    IORING_OP_FADVISE = 24
    IORING_OP_MADVISE = 25
    IORING_OP_SEND = 26
    IORING_OP_RECV = 27
    IORING_OP_OPENAT2 = 28
    IORING_OP_EPOLL_CTL = 29
    IORING_OP_SPLICE = 30
    IORING_OP_PROVIDE_BUFFERS = 31
    IORING_OP_REMOVE_BUFFERS = 32
    IORING_OP_TEE = 33
    IORING_OP_SHUTDOWN = 34
    IORING_OP_RENAMEAT = 35
    IORING_OP_UNLINKAT = 36
    IORING_OP_MKDIRAT = 37
    IORING_OP_SYMLINKAT = 38
    IORING_OP_LINKAT = 39
    IORING_OP_MSG_RING = 40
    IORING_OP_FSETXATTR = 41
    IORING_OP_SETXATTR = 42
    IORING_OP_FGETXATTR = 43
    IORING_OP_GETXATTR = 44
    IORING_OP_SOCKET = 45
    IORING_OP_URING_CMD = 46
    IORING_OP_SEND_ZC = 47
    IORING_OP_SENDMSG_ZC = 48
    IORING_OP_READ_MULTISHOT = 49
    IORING_OP_WAITID = 50
    IORING_OP_FUTEX_WAIT = 51
    IORING_OP_FUTEX_WAKE = 52
    IORING_OP_FUTEX_WAITV = 53
    IORING_OP_FIXED_FD_INSTALL = 54
    IORING_OP_FTRUNCATE = 55
    IORING_OP_BIND = 56
    IORING_OP_LISTEN = 57
    IORING_OP_LAST = 58
end

@cenum io_uring_msg_ring_flags::UInt32 begin
    IORING_MSG_DATA = 0
    IORING_MSG_SEND_FD = 1
end

struct io_uring_cqe
    user_data::__u64
    res::__s32
    flags::__u32
    big_cqe::Ptr{__u64}
end

struct io_sqring_offsets
    head::__u32
    tail::__u32
    ring_mask::__u32
    ring_entries::__u32
    flags::__u32
    dropped::__u32
    array::__u32
    resv1::__u32
    user_addr::__u64
end

struct io_cqring_offsets
    head::__u32
    tail::__u32
    ring_mask::__u32
    ring_entries::__u32
    overflow::__u32
    cqes::__u32
    flags::__u32
    resv1::__u32
    user_addr::__u64
end

struct io_uring_params
    sq_entries::__u32
    cq_entries::__u32
    flags::__u32
    sq_thread_cpu::__u32
    sq_thread_idle::__u32
    features::__u32
    wq_fd::__u32
    resv::NTuple{3, __u32}
    sq_off::io_sqring_offsets
    cq_off::io_cqring_offsets
end

@cenum io_uring_register_op::UInt32 begin
    IORING_REGISTER_BUFFERS = 0
    IORING_UNREGISTER_BUFFERS = 1
    IORING_REGISTER_FILES = 2
    IORING_UNREGISTER_FILES = 3
    IORING_REGISTER_EVENTFD = 4
    IORING_UNREGISTER_EVENTFD = 5
    IORING_REGISTER_FILES_UPDATE = 6
    IORING_REGISTER_EVENTFD_ASYNC = 7
    IORING_REGISTER_PROBE = 8
    IORING_REGISTER_PERSONALITY = 9
    IORING_UNREGISTER_PERSONALITY = 10
    IORING_REGISTER_RESTRICTIONS = 11
    IORING_REGISTER_ENABLE_RINGS = 12
    IORING_REGISTER_FILES2 = 13
    IORING_REGISTER_FILES_UPDATE2 = 14
    IORING_REGISTER_BUFFERS2 = 15
    IORING_REGISTER_BUFFERS_UPDATE = 16
    IORING_REGISTER_IOWQ_AFF = 17
    IORING_UNREGISTER_IOWQ_AFF = 18
    IORING_REGISTER_IOWQ_MAX_WORKERS = 19
    IORING_REGISTER_RING_FDS = 20
    IORING_UNREGISTER_RING_FDS = 21
    IORING_REGISTER_PBUF_RING = 22
    IORING_UNREGISTER_PBUF_RING = 23
    IORING_REGISTER_SYNC_CANCEL = 24
    IORING_REGISTER_FILE_ALLOC_RANGE = 25
    IORING_REGISTER_PBUF_STATUS = 26
    IORING_REGISTER_NAPI = 27
    IORING_UNREGISTER_NAPI = 28
    IORING_REGISTER_CLOCK = 29
    IORING_REGISTER_CLONE_BUFFERS = 30
    IORING_REGISTER_LAST = 31
    IORING_REGISTER_USE_REGISTERED_RING = 0x0000000080000000
end

@cenum io_wq_type::UInt32 begin
    IO_WQ_BOUND = 0
    IO_WQ_UNBOUND = 1
end

struct io_uring_files_update
    data::NTuple{16, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_files_update}, f::Symbol)
    f === :offset && return Ptr{__u32}(x + 0)
    f === :resv && return Ptr{__u32}(x + 4)
    f === :fds && return Ptr{__u64}(x + 8)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_files_update, f::Symbol)
    r = Ref{io_uring_files_update}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_files_update}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_files_update}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_files_update, private::Bool = false)
    (:offset, :resv, :fds, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct io_uring_rsrc_register
    data::NTuple{32, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_rsrc_register}, f::Symbol)
    f === :nr && return Ptr{__u32}(x + 0)
    f === :flags && return Ptr{__u32}(x + 4)
    f === :resv2 && return Ptr{__u64}(x + 8)
    f === :data && return Ptr{__u64}(x + 16)
    f === :tags && return Ptr{__u64}(x + 24)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_rsrc_register, f::Symbol)
    r = Ref{io_uring_rsrc_register}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_rsrc_register}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_rsrc_register}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_rsrc_register, private::Bool = false)
    (:nr, :flags, :resv2, :data, :tags, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct io_uring_rsrc_update
    data::NTuple{16, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_rsrc_update}, f::Symbol)
    f === :offset && return Ptr{__u32}(x + 0)
    f === :resv && return Ptr{__u32}(x + 4)
    f === :data && return Ptr{__u64}(x + 8)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_rsrc_update, f::Symbol)
    r = Ref{io_uring_rsrc_update}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_rsrc_update}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_rsrc_update}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_rsrc_update, private::Bool = false)
    (:offset, :resv, :data, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct io_uring_rsrc_update2
    data::NTuple{32, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_rsrc_update2}, f::Symbol)
    f === :offset && return Ptr{__u32}(x + 0)
    f === :resv && return Ptr{__u32}(x + 4)
    f === :data && return Ptr{__u64}(x + 8)
    f === :tags && return Ptr{__u64}(x + 16)
    f === :nr && return Ptr{__u32}(x + 24)
    f === :resv2 && return Ptr{__u32}(x + 28)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_rsrc_update2, f::Symbol)
    r = Ref{io_uring_rsrc_update2}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_rsrc_update2}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_rsrc_update2}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_rsrc_update2, private::Bool = false)
    (:offset, :resv, :data, :tags, :nr, :resv2, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct io_uring_probe_op
    op::__u8
    resv::__u8
    flags::__u16
    resv2::__u32
end

struct io_uring_probe
    last_op::__u8
    ops_len::__u8
    resv::__u16
    resv2::NTuple{3, __u32}
    ops::Ptr{io_uring_probe_op}
end

struct io_uring_restriction
    data::NTuple{16, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_restriction}, f::Symbol)
    f === :opcode && return Ptr{__u16}(x + 0)
    f === :register_op && return Ptr{__u8}(x + 2)
    f === :sqe_op && return Ptr{__u8}(x + 2)
    f === :sqe_flags && return Ptr{__u8}(x + 2)
    f === :resv && return Ptr{__u8}(x + 3)
    f === :resv2 && return Ptr{NTuple{3, __u32}}(x + 4)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_restriction, f::Symbol)
    r = Ref{io_uring_restriction}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_restriction}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_restriction}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_restriction, private::Bool = false)
    (:opcode, :register_op, :sqe_op, :sqe_flags, :resv, :resv2, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct io_uring_clock_register
    clockid::__u32
    __resv::NTuple{3, __u32}
end

@cenum var"##Ctag#277"::UInt32 begin
    IORING_REGISTER_SRC_REGISTERED = 1
end

struct io_uring_clone_buffers
    src_fd::__u32
    flags::__u32
    pad::NTuple{6, __u32}
end

struct io_uring_buf
    addr::__u64
    len::__u32
    bid::__u16
    resv::__u16
end

struct io_uring_buf_ring
    data::NTuple{16, UInt8}
end

function Base.getproperty(x::Ptr{io_uring_buf_ring}, f::Symbol)
    f === :resv1 && return Ptr{__u64}(x + 0)
    f === :resv2 && return Ptr{__u32}(x + 8)
    f === :resv3 && return Ptr{__u16}(x + 12)
    f === :tail && return Ptr{__u16}(x + 14)
    f === :bufs && return Ptr{NTuple{0, io_uring_buf}}(x + 0)
    return getfield(x, f)
end

function Base.getproperty(x::io_uring_buf_ring, f::Symbol)
    r = Ref{io_uring_buf_ring}(x)
    ptr = Base.unsafe_convert(Ptr{io_uring_buf_ring}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{io_uring_buf_ring}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::io_uring_buf_ring, private::Bool = false)
    (:resv1, :resv2, :resv3, :tail, :bufs, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

@cenum io_uring_register_pbuf_ring_flags::UInt32 begin
    IOU_PBUF_RING_MMAP = 1
    IOU_PBUF_RING_INC = 2
end

struct io_uring_buf_reg
    ring_addr::__u64
    ring_entries::__u32
    bgid::__u16
    flags::__u16
    resv::NTuple{3, __u64}
end

struct io_uring_buf_status
    buf_group::__u32
    head::__u32
    resv::NTuple{8, __u32}
end

struct io_uring_napi
    busy_poll_to::__u32
    prefer_busy_poll::__u8
    pad::NTuple{3, __u8}
    resv::__u64
end

@cenum io_uring_register_restriction_op::UInt32 begin
    IORING_RESTRICTION_REGISTER_OP = 0
    IORING_RESTRICTION_SQE_OP = 1
    IORING_RESTRICTION_SQE_FLAGS_ALLOWED = 2
    IORING_RESTRICTION_SQE_FLAGS_REQUIRED = 3
    IORING_RESTRICTION_LAST = 4
end

struct io_uring_getevents_arg
    sigmask::__u64
    sigmask_sz::__u32
    min_wait_usec::__u32
    ts::__u64
end

struct io_uring_sync_cancel_reg
    addr::__u64
    fd::__s32
    flags::__u32
    timeout::__kernel_timespec
    opcode::__u8
    pad::NTuple{7, __u8}
    pad2::NTuple{3, __u64}
end

struct io_uring_file_index_range
    off::__u32
    len::__u32
    resv::__u64
end

struct io_uring_recvmsg_out
    namelen::__u32
    controllen::__u32
    payloadlen::__u32
    flags::__u32
end

@cenum io_uring_socket_op::UInt32 begin
    SOCKET_URING_OP_SIOCINQ = 0
    SOCKET_URING_OP_SIOCOUTQ = 1
    SOCKET_URING_OP_GETSOCKOPT = 2
    SOCKET_URING_OP_SETSOCKOPT = 3
end


const IORING_FILE_INDEX_ALLOC = ~(Cuint(0))

const IOSQE_FIXED_FILE = Cuint(1) << IOSQE_FIXED_FILE_BIT

const IOSQE_IO_DRAIN = Cuint(1) << IOSQE_IO_DRAIN_BIT

const IOSQE_IO_LINK = Cuint(1) << IOSQE_IO_LINK_BIT

const IOSQE_IO_HARDLINK = Cuint(1) << IOSQE_IO_HARDLINK_BIT

const IOSQE_ASYNC = Cuint(1) << IOSQE_ASYNC_BIT

const IOSQE_BUFFER_SELECT = Cuint(1) << IOSQE_BUFFER_SELECT_BIT

const IOSQE_CQE_SKIP_SUCCESS = Cuint(1) << IOSQE_CQE_SKIP_SUCCESS_BIT

const IORING_SETUP_IOPOLL = Cuint(1) << 0

const IORING_SETUP_SQPOLL = Cuint(1) << 1

const IORING_SETUP_SQ_AFF = Cuint(1) << 2

const IORING_SETUP_CQSIZE = Cuint(1) << 3

const IORING_SETUP_CLAMP = Cuint(1) << 4

const IORING_SETUP_ATTACH_WQ = Cuint(1) << 5

const IORING_SETUP_R_DISABLED = Cuint(1) << 6

const IORING_SETUP_SUBMIT_ALL = Cuint(1) << 7

const IORING_SETUP_COOP_TASKRUN = Cuint(1) << 8

const IORING_SETUP_TASKRUN_FLAG = Cuint(1) << 9

const IORING_SETUP_SQE128 = Cuint(1) << 10

const IORING_SETUP_CQE32 = Cuint(1) << 11

const IORING_SETUP_SINGLE_ISSUER = Cuint(1) << 12

const IORING_SETUP_DEFER_TASKRUN = Cuint(1) << 13

const IORING_SETUP_NO_MMAP = Cuint(1) << 14

const IORING_SETUP_REGISTERED_FD_ONLY = Cuint(1) << 15

const IORING_SETUP_NO_SQARRAY = Cuint(1) << 16

const IORING_URING_CMD_FIXED = Cuint(1) << 0

const IORING_URING_CMD_MASK = IORING_URING_CMD_FIXED

const IORING_FSYNC_DATASYNC = Cuint(1) << 0

const IORING_TIMEOUT_ABS = Cuint(1) << 0

const IORING_TIMEOUT_UPDATE = Cuint(1) << 1

const IORING_TIMEOUT_BOOTTIME = Cuint(1) << 2

const IORING_TIMEOUT_REALTIME = Cuint(1) << 3

const IORING_LINK_TIMEOUT_UPDATE = Cuint(1) << 4

const IORING_TIMEOUT_ETIME_SUCCESS = Cuint(1) << 5

const IORING_TIMEOUT_MULTISHOT = Cuint(1) << 6

const IORING_TIMEOUT_CLOCK_MASK = IORING_TIMEOUT_BOOTTIME | IORING_TIMEOUT_REALTIME

const IORING_TIMEOUT_UPDATE_MASK = IORING_TIMEOUT_UPDATE | IORING_LINK_TIMEOUT_UPDATE

const SPLICE_F_FD_IN_FIXED = Cuint(1) << 31

const IORING_POLL_ADD_MULTI = Cuint(1) << 0

const IORING_POLL_UPDATE_EVENTS = Cuint(1) << 1

const IORING_POLL_UPDATE_USER_DATA = Cuint(1) << 2

const IORING_POLL_ADD_LEVEL = Cuint(1) << 3

const IORING_ASYNC_CANCEL_ALL = Cuint(1) << 0

const IORING_ASYNC_CANCEL_FD = Cuint(1) << 1

const IORING_ASYNC_CANCEL_ANY = Cuint(1) << 2

const IORING_ASYNC_CANCEL_FD_FIXED = Cuint(1) << 3

const IORING_ASYNC_CANCEL_USERDATA = Cuint(1) << 4

const IORING_ASYNC_CANCEL_OP = Cuint(1) << 5

const IORING_RECVSEND_POLL_FIRST = Cuint(1) << 0

const IORING_RECV_MULTISHOT = Cuint(1) << 1

const IORING_RECVSEND_FIXED_BUF = Cuint(1) << 2

const IORING_SEND_ZC_REPORT_USAGE = Cuint(1) << 3

const IORING_RECVSEND_BUNDLE = Cuint(1) << 4

const IORING_NOTIF_USAGE_ZC_COPIED = Cuint(1) << 31

const IORING_ACCEPT_MULTISHOT = Cuint(1) << 0

const IORING_ACCEPT_DONTWAIT = Cuint(1) << 1

const IORING_ACCEPT_POLL_FIRST = Cuint(1) << 2

const IORING_MSG_RING_CQE_SKIP = Cuint(1) << 0

const IORING_MSG_RING_FLAGS_PASS = Cuint(1) << 1

const IORING_FIXED_FD_NO_CLOEXEC = Cuint(1) << 0

const IORING_NOP_INJECT_RESULT = Cuint(1) << 0

const IORING_CQE_F_BUFFER = Cuint(1) << 0

const IORING_CQE_F_MORE = Cuint(1) << 1

const IORING_CQE_F_SOCK_NONEMPTY = Cuint(1) << 2

const IORING_CQE_F_NOTIF = Cuint(1) << 3

const IORING_CQE_F_BUF_MORE = Cuint(1) << 4

const IORING_CQE_BUFFER_SHIFT = 16

const IORING_OFF_SQ_RING = Culonglong(0)

const IORING_OFF_CQ_RING = Culonglong(0x08000000)

const IORING_OFF_SQES = Culonglong(0x10000000)

const IORING_OFF_PBUF_RING = Culonglong(0x80000000)

const IORING_OFF_PBUF_SHIFT = 16

const IORING_OFF_MMAP_MASK = Culonglong(0xf8000000)

const IORING_SQ_NEED_WAKEUP = Cuint(1) << 0

const IORING_SQ_CQ_OVERFLOW = Cuint(1) << 1

const IORING_SQ_TASKRUN = Cuint(1) << 2

const IORING_CQ_EVENTFD_DISABLED = Cuint(1) << 0

const IORING_ENTER_GETEVENTS = Cuint(1) << 0

const IORING_ENTER_SQ_WAKEUP = Cuint(1) << 1

const IORING_ENTER_SQ_WAIT = Cuint(1) << 2

const IORING_ENTER_EXT_ARG = Cuint(1) << 3

const IORING_ENTER_REGISTERED_RING = Cuint(1) << 4

const IORING_ENTER_ABS_TIMER = Cuint(1) << 5

const IORING_FEAT_SINGLE_MMAP = Cuint(1) << 0

const IORING_FEAT_NODROP = Cuint(1) << 1

const IORING_FEAT_SUBMIT_STABLE = Cuint(1) << 2

const IORING_FEAT_RW_CUR_POS = Cuint(1) << 3

const IORING_FEAT_CUR_PERSONALITY = Cuint(1) << 4

const IORING_FEAT_FAST_POLL = Cuint(1) << 5

const IORING_FEAT_POLL_32BITS = Cuint(1) << 6

const IORING_FEAT_SQPOLL_NONFIXED = Cuint(1) << 7

const IORING_FEAT_EXT_ARG = Cuint(1) << 8

const IORING_FEAT_NATIVE_WORKERS = Cuint(1) << 9

const IORING_FEAT_RSRC_TAGS = Cuint(1) << 10

const IORING_FEAT_CQE_SKIP = Cuint(1) << 11

const IORING_FEAT_LINKED_FILE = Cuint(1) << 12

const IORING_FEAT_REG_REG_RING = Cuint(1) << 13

const IORING_FEAT_RECVSEND_BUNDLE = Cuint(1) << 14

const IORING_FEAT_MIN_TIMEOUT = Cuint(1) << 15

const IORING_RSRC_REGISTER_SPARSE = Cuint(1) << 0

const IORING_REGISTER_FILES_SKIP = -2

const IO_URING_OP_SUPPORTED = Cuint(1) << 0

# exports
const PREFIXES = ["io_uring"]
for name in names(@__MODULE__; all=true), prefix in PREFIXES
    if startswith(string(name), prefix)
        @eval export $name
    end
end

end # module
