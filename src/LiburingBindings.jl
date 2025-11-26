module LiburingBindings

using Liburing_jll
export Liburing_jll

using CEnum: CEnum, @cenum

const __uid_t = Cuint

const __mode_t = Cuint

const __off_t = Clong

const __pid_t = Cint

const __clock_t = Clong

const __id_t = Cuint

const __socklen_t = Cuint

const mode_t = __mode_t

const off_t = __off_t

const id_t = __id_t

struct __sigset_t
    __val::NTuple{16, Culong}
end

const sigset_t = __sigset_t

const socklen_t = __socklen_t

struct sigval
    data::NTuple{8, UInt8}
end

function Base.getproperty(x::Ptr{sigval}, f::Symbol)
    f === :sival_int && return Ptr{Cint}(x + 0)
    f === :sival_ptr && return Ptr{Ptr{Cvoid}}(x + 0)
    return getfield(x, f)
end

function Base.getproperty(x::sigval, f::Symbol)
    r = Ref{sigval}(x)
    ptr = Base.unsafe_convert(Ptr{sigval}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{sigval}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::sigval, private::Bool = false)
    (:sival_int, :sival_ptr, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

const sigval_t = sigval

struct var"##Ctag#291"
    data::NTuple{112, UInt8}
end

function Base.getproperty(x::Ptr{var"##Ctag#291"}, f::Symbol)
    f === :_pad && return Ptr{NTuple{28, Cint}}(x + 0)
    f === :_kill && return Ptr{var"##Ctag#292"}(x + 0)
    f === :_timer && return Ptr{var"##Ctag#293"}(x + 0)
    f === :_rt && return Ptr{var"##Ctag#294"}(x + 0)
    f === :_sigchld && return Ptr{var"##Ctag#295"}(x + 0)
    f === :_sigfault && return Ptr{var"##Ctag#296"}(x + 0)
    f === :_sigpoll && return Ptr{var"##Ctag#297"}(x + 0)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#291", f::Symbol)
    r = Ref{var"##Ctag#291"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#291"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#291"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::var"##Ctag#291", private::Bool = false)
    (:_pad, :_kill, :_timer, :_rt, :_sigchld, :_sigfault, :_sigpoll, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

struct siginfo
    data::NTuple{128, UInt8}
end

function Base.getproperty(x::Ptr{siginfo}, f::Symbol)
    f === :si_signo && return Ptr{Cint}(x + 0)
    f === :si_errno && return Ptr{Cint}(x + 4)
    f === :si_code && return Ptr{Cint}(x + 8)
    f === :_sifields && return Ptr{var"##Ctag#291"}(x + 16)
    return getfield(x, f)
end

function Base.getproperty(x::siginfo, f::Symbol)
    r = Ref{siginfo}(x)
    ptr = Base.unsafe_convert(Ptr{siginfo}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{siginfo}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end

function Base.propertynames(x::siginfo, private::Bool = false)
    (:si_signo, :si_errno, :si_code, :_sifields, if private
            fieldnames(typeof(x))
        else
            ()
        end...)
end

const siginfo_t = siginfo

const __u8 = Cuchar

const __u16 = Cushort

const __s32 = Cint

const __u32 = Cuint

const __u64 = Culonglong

@cenum idtype_t::UInt32 begin
    P_ALL = 0
    P_PID = 1
    P_PGID = 2
end

const __kernel_rwf_t = Cint

struct __kernel_timespec
    tv_sec::Int64
    tv_nsec::Clonglong
end

struct open_how
    flags::UInt64
    mode::UInt64
    resolve::UInt64
end

struct futex_waitv
    val::UInt64
    uaddr::UInt64
    flags::UInt32
    __reserved::UInt32
end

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

@cenum var"##Ctag#290"::UInt32 begin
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

struct io_uring_sq
    khead::Ptr{Cuint}
    ktail::Ptr{Cuint}
    kring_mask::Ptr{Cuint}
    kring_entries::Ptr{Cuint}
    kflags::Ptr{Cuint}
    kdropped::Ptr{Cuint}
    array::Ptr{Cuint}
    sqes::Ptr{io_uring_sqe}
    sqe_head::Cuint
    sqe_tail::Cuint
    ring_sz::Csize_t
    ring_ptr::Ptr{Cvoid}
    ring_mask::Cuint
    ring_entries::Cuint
    pad::NTuple{2, Cuint}
end

struct io_uring_cq
    khead::Ptr{Cuint}
    ktail::Ptr{Cuint}
    kring_mask::Ptr{Cuint}
    kring_entries::Ptr{Cuint}
    kflags::Ptr{Cuint}
    koverflow::Ptr{Cuint}
    cqes::Ptr{io_uring_cqe}
    ring_sz::Csize_t
    ring_ptr::Ptr{Cvoid}
    ring_mask::Cuint
    ring_entries::Cuint
    pad::NTuple{2, Cuint}
end

struct io_uring
    sq::io_uring_sq
    cq::io_uring_cq
    flags::Cuint
    ring_fd::Cint
    features::Cuint
    enter_ring_fd::Cint
    int_flags::__u8
    pad::NTuple{3, __u8}
    pad2::Cuint
end

function io_uring_get_probe_ring(ring)
    ccall((:io_uring_get_probe_ring, liburing), Ptr{io_uring_probe}, (Ptr{io_uring},), ring)
end

function io_uring_get_probe()
    ccall((:io_uring_get_probe, liburing), Ptr{io_uring_probe}, ())
end

function io_uring_free_probe(probe)
    ccall((:io_uring_free_probe, liburing), Cvoid, (Ptr{io_uring_probe},), probe)
end

function io_uring_opcode_supported(p, op)
    ccall((:io_uring_opcode_supported, liburing), Cint, (Ptr{io_uring_probe}, Cint), p, op)
end

function io_uring_queue_init_mem(entries, ring, p, buf, buf_size)
    ccall((:io_uring_queue_init_mem, liburing), Cint, (Cuint, Ptr{io_uring}, Ptr{io_uring_params}, Ptr{Cvoid}, Csize_t), entries, ring, p, buf, buf_size)
end

function io_uring_queue_init_params(entries, ring, p)
    ccall((:io_uring_queue_init_params, liburing), Cint, (Cuint, Ptr{io_uring}, Ptr{io_uring_params}), entries, ring, p)
end

function io_uring_queue_init(entries, ring, flags)
    ccall((:io_uring_queue_init, liburing), Cint, (Cuint, Ptr{io_uring}, Cuint), entries, ring, flags)
end

function io_uring_queue_mmap(fd, p, ring)
    ccall((:io_uring_queue_mmap, liburing), Cint, (Cint, Ptr{io_uring_params}, Ptr{io_uring}), fd, p, ring)
end

function io_uring_ring_dontfork(ring)
    ccall((:io_uring_ring_dontfork, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_queue_exit(ring)
    ccall((:io_uring_queue_exit, liburing), Cvoid, (Ptr{io_uring},), ring)
end

function io_uring_peek_batch_cqe(ring, cqes, count)
    ccall((:io_uring_peek_batch_cqe, liburing), Cuint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint), ring, cqes, count)
end

function io_uring_wait_cqes(ring, cqe_ptr, wait_nr, ts, sigmask)
    ccall((:io_uring_wait_cqes, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint, Ptr{__kernel_timespec}, Ptr{sigset_t}), ring, cqe_ptr, wait_nr, ts, sigmask)
end

function io_uring_wait_cqes_min_timeout(ring, cqe_ptr, wait_nr, ts, min_ts_usec, sigmask)
    ccall((:io_uring_wait_cqes_min_timeout, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint, Ptr{__kernel_timespec}, Cuint, Ptr{sigset_t}), ring, cqe_ptr, wait_nr, ts, min_ts_usec, sigmask)
end

function io_uring_wait_cqe_timeout(ring, cqe_ptr, ts)
    ccall((:io_uring_wait_cqe_timeout, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Ptr{__kernel_timespec}), ring, cqe_ptr, ts)
end

function io_uring_submit(ring)
    ccall((:io_uring_submit, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_submit_and_wait(ring, wait_nr)
    ccall((:io_uring_submit_and_wait, liburing), Cint, (Ptr{io_uring}, Cuint), ring, wait_nr)
end

function io_uring_submit_and_wait_timeout(ring, cqe_ptr, wait_nr, ts, sigmask)
    ccall((:io_uring_submit_and_wait_timeout, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint, Ptr{__kernel_timespec}, Ptr{sigset_t}), ring, cqe_ptr, wait_nr, ts, sigmask)
end

function io_uring_submit_and_wait_min_timeout(ring, cqe_ptr, wait_nr, ts, min_wait, sigmask)
    ccall((:io_uring_submit_and_wait_min_timeout, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint, Ptr{__kernel_timespec}, Cuint, Ptr{sigset_t}), ring, cqe_ptr, wait_nr, ts, min_wait, sigmask)
end

function io_uring_clone_buffers(dst, src)
    ccall((:io_uring_clone_buffers, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring}), dst, src)
end

function io_uring_register_buffers(ring, iovecs, nr_iovecs)
    ccall((:io_uring_register_buffers, liburing), Cint, (Ptr{io_uring}, Ptr{Cvoid}, Cuint), ring, iovecs, nr_iovecs)
end

function io_uring_register_buffers_tags(ring, iovecs, tags, nr)
    ccall((:io_uring_register_buffers_tags, liburing), Cint, (Ptr{io_uring}, Ptr{Cvoid}, Ptr{__u64}, Cuint), ring, iovecs, tags, nr)
end

function io_uring_register_buffers_sparse(ring, nr)
    ccall((:io_uring_register_buffers_sparse, liburing), Cint, (Ptr{io_uring}, Cuint), ring, nr)
end

function io_uring_register_buffers_update_tag(ring, off, iovecs, tags, nr)
    ccall((:io_uring_register_buffers_update_tag, liburing), Cint, (Ptr{io_uring}, Cuint, Ptr{Cvoid}, Ptr{__u64}, Cuint), ring, off, iovecs, tags, nr)
end

function io_uring_unregister_buffers(ring)
    ccall((:io_uring_unregister_buffers, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_register_files(ring, files, nr_files)
    ccall((:io_uring_register_files, liburing), Cint, (Ptr{io_uring}, Ptr{Cint}, Cuint), ring, files, nr_files)
end

function io_uring_register_files_tags(ring, files, tags, nr)
    ccall((:io_uring_register_files_tags, liburing), Cint, (Ptr{io_uring}, Ptr{Cint}, Ptr{__u64}, Cuint), ring, files, tags, nr)
end

function io_uring_register_files_sparse(ring, nr)
    ccall((:io_uring_register_files_sparse, liburing), Cint, (Ptr{io_uring}, Cuint), ring, nr)
end

function io_uring_register_files_update_tag(ring, off, files, tags, nr_files)
    ccall((:io_uring_register_files_update_tag, liburing), Cint, (Ptr{io_uring}, Cuint, Ptr{Cint}, Ptr{__u64}, Cuint), ring, off, files, tags, nr_files)
end

function io_uring_unregister_files(ring)
    ccall((:io_uring_unregister_files, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_register_files_update(ring, off, files, nr_files)
    ccall((:io_uring_register_files_update, liburing), Cint, (Ptr{io_uring}, Cuint, Ptr{Cint}, Cuint), ring, off, files, nr_files)
end

function io_uring_register_eventfd(ring, fd)
    ccall((:io_uring_register_eventfd, liburing), Cint, (Ptr{io_uring}, Cint), ring, fd)
end

function io_uring_register_eventfd_async(ring, fd)
    ccall((:io_uring_register_eventfd_async, liburing), Cint, (Ptr{io_uring}, Cint), ring, fd)
end

function io_uring_unregister_eventfd(ring)
    ccall((:io_uring_unregister_eventfd, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_register_probe(ring, p, nr)
    ccall((:io_uring_register_probe, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_probe}, Cuint), ring, p, nr)
end

function io_uring_register_personality(ring)
    ccall((:io_uring_register_personality, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_unregister_personality(ring, id)
    ccall((:io_uring_unregister_personality, liburing), Cint, (Ptr{io_uring}, Cint), ring, id)
end

function io_uring_register_restrictions(ring, res, nr_res)
    ccall((:io_uring_register_restrictions, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_restriction}, Cuint), ring, res, nr_res)
end

function io_uring_enable_rings(ring)
    ccall((:io_uring_enable_rings, liburing), Cint, (Ptr{io_uring},), ring)
end

function __io_uring_sqring_wait(ring)
    ccall((:__io_uring_sqring_wait, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_unregister_iowq_aff(ring)
    ccall((:io_uring_unregister_iowq_aff, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_register_iowq_max_workers(ring, values)
    ccall((:io_uring_register_iowq_max_workers, liburing), Cint, (Ptr{io_uring}, Ptr{Cuint}), ring, values)
end

function io_uring_register_ring_fd(ring)
    ccall((:io_uring_register_ring_fd, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_unregister_ring_fd(ring)
    ccall((:io_uring_unregister_ring_fd, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_close_ring_fd(ring)
    ccall((:io_uring_close_ring_fd, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_register_buf_ring(ring, reg, flags)
    ccall((:io_uring_register_buf_ring, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_buf_reg}, Cuint), ring, reg, flags)
end

function io_uring_unregister_buf_ring(ring, bgid)
    ccall((:io_uring_unregister_buf_ring, liburing), Cint, (Ptr{io_uring}, Cint), ring, bgid)
end

function io_uring_buf_ring_head(ring, buf_group, head)
    ccall((:io_uring_buf_ring_head, liburing), Cint, (Ptr{io_uring}, Cint, Ptr{UInt16}), ring, buf_group, head)
end

function io_uring_register_sync_cancel(ring, reg)
    ccall((:io_uring_register_sync_cancel, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_sync_cancel_reg}), ring, reg)
end

function io_uring_register_file_alloc_range(ring, off, len)
    ccall((:io_uring_register_file_alloc_range, liburing), Cint, (Ptr{io_uring}, Cuint, Cuint), ring, off, len)
end

function io_uring_register_napi(ring, napi)
    ccall((:io_uring_register_napi, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_napi}), ring, napi)
end

function io_uring_unregister_napi(ring, napi)
    ccall((:io_uring_unregister_napi, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_napi}), ring, napi)
end

function io_uring_register_clock(ring, arg)
    ccall((:io_uring_register_clock, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_clock_register}), ring, arg)
end

function io_uring_get_events(ring)
    ccall((:io_uring_get_events, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_submit_and_get_events(ring)
    ccall((:io_uring_submit_and_get_events, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_enter(fd, to_submit, min_complete, flags, sig)
    ccall((:io_uring_enter, liburing), Cint, (Cuint, Cuint, Cuint, Cuint, Ptr{sigset_t}), fd, to_submit, min_complete, flags, sig)
end

function io_uring_enter2(fd, to_submit, min_complete, flags, sig, sz)
    ccall((:io_uring_enter2, liburing), Cint, (Cuint, Cuint, Cuint, Cuint, Ptr{sigset_t}, Csize_t), fd, to_submit, min_complete, flags, sig, sz)
end

function io_uring_setup(entries, p)
    ccall((:io_uring_setup, liburing), Cint, (Cuint, Ptr{io_uring_params}), entries, p)
end

function io_uring_register(fd, opcode, arg, nr_args)
    ccall((:io_uring_register, liburing), Cint, (Cuint, Cuint, Ptr{Cvoid}, Cuint), fd, opcode, arg, nr_args)
end

function io_uring_setup_buf_ring(ring, nentries, bgid, flags, err)
    ccall((:io_uring_setup_buf_ring, liburing), Ptr{io_uring_buf_ring}, (Ptr{io_uring}, Cuint, Cint, Cuint, Ptr{Cint}), ring, nentries, bgid, flags, err)
end

function io_uring_free_buf_ring(ring, br, nentries, bgid)
    ccall((:io_uring_free_buf_ring, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_buf_ring}, Cuint, Cint), ring, br, nentries, bgid)
end

function __io_uring_get_cqe(ring, cqe_ptr, submit, wait_nr, sigmask)
    ccall((:__io_uring_get_cqe, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint, Cuint, Ptr{sigset_t}), ring, cqe_ptr, submit, wait_nr, sigmask)
end

function io_uring_cq_advance(ring, nr)
    ccall((:io_uring_cq_advance, liburing), Cvoid, (Ptr{io_uring}, Cuint), ring, nr)
end

function io_uring_cqe_seen(ring, cqe)
    ccall((:io_uring_cqe_seen, liburing), Cvoid, (Ptr{io_uring}, Ptr{io_uring_cqe}), ring, cqe)
end

function io_uring_sqe_set_data(sqe, data)
    ccall((:io_uring_sqe_set_data, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}), sqe, data)
end

function io_uring_cqe_get_data(cqe)
    ccall((:io_uring_cqe_get_data, liburing), Ptr{Cvoid}, (Ptr{io_uring_cqe},), cqe)
end

function io_uring_sqe_set_data64(sqe, data)
    ccall((:io_uring_sqe_set_data64, liburing), Cvoid, (Ptr{io_uring_sqe}, __u64), sqe, data)
end

function io_uring_cqe_get_data64(cqe)
    ccall((:io_uring_cqe_get_data64, liburing), __u64, (Ptr{io_uring_cqe},), cqe)
end

function io_uring_sqe_set_flags(sqe, flags)
    ccall((:io_uring_sqe_set_flags, liburing), Cvoid, (Ptr{io_uring_sqe}, Cuint), sqe, flags)
end

function __io_uring_set_target_fixed_file(sqe, file_index)
    ccall((:__io_uring_set_target_fixed_file, liburing), Cvoid, (Ptr{io_uring_sqe}, Cuint), sqe, file_index)
end

function io_uring_initialize_sqe(sqe)
    ccall((:io_uring_initialize_sqe, liburing), Cvoid, (Ptr{io_uring_sqe},), sqe)
end

function io_uring_prep_rw(op, sqe, fd, addr, len, offset)
    ccall((:io_uring_prep_rw, liburing), Cvoid, (Cint, Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64), op, sqe, fd, addr, len, offset)
end

function io_uring_prep_splice(sqe, fd_in, off_in, fd_out, off_out, nbytes, splice_flags)
    ccall((:io_uring_prep_splice, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Int64, Cint, Int64, Cuint, Cuint), sqe, fd_in, off_in, fd_out, off_out, nbytes, splice_flags)
end

function io_uring_prep_tee(sqe, fd_in, fd_out, nbytes, splice_flags)
    ccall((:io_uring_prep_tee, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cuint, Cuint), sqe, fd_in, fd_out, nbytes, splice_flags)
end

function io_uring_prep_readv(sqe, fd, iovecs, nr_vecs, offset)
    ccall((:io_uring_prep_readv, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64), sqe, fd, iovecs, nr_vecs, offset)
end

function io_uring_prep_readv2(sqe, fd, iovecs, nr_vecs, offset, flags)
    ccall((:io_uring_prep_readv2, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64, Cint), sqe, fd, iovecs, nr_vecs, offset, flags)
end

function io_uring_prep_read_fixed(sqe, fd, buf, nbytes, offset, buf_index)
    ccall((:io_uring_prep_read_fixed, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64, Cint), sqe, fd, buf, nbytes, offset, buf_index)
end

function io_uring_prep_writev(sqe, fd, iovecs, nr_vecs, offset)
    ccall((:io_uring_prep_writev, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64), sqe, fd, iovecs, nr_vecs, offset)
end

function io_uring_prep_writev2(sqe, fd, iovecs, nr_vecs, offset, flags)
    ccall((:io_uring_prep_writev2, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64, Cint), sqe, fd, iovecs, nr_vecs, offset, flags)
end

function io_uring_prep_write_fixed(sqe, fd, buf, nbytes, offset, buf_index)
    ccall((:io_uring_prep_write_fixed, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64, Cint), sqe, fd, buf, nbytes, offset, buf_index)
end

function io_uring_prep_recvmsg(sqe, fd, msg, flags)
    ccall((:io_uring_prep_recvmsg, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint), sqe, fd, msg, flags)
end

function io_uring_prep_recvmsg_multishot(sqe, fd, msg, flags)
    ccall((:io_uring_prep_recvmsg_multishot, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint), sqe, fd, msg, flags)
end

function io_uring_prep_sendmsg(sqe, fd, msg, flags)
    ccall((:io_uring_prep_sendmsg, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint), sqe, fd, msg, flags)
end

function __io_uring_prep_poll_mask(poll_mask)
    ccall((:__io_uring_prep_poll_mask, liburing), Cuint, (Cuint,), poll_mask)
end

function io_uring_prep_poll_add(sqe, fd, poll_mask)
    ccall((:io_uring_prep_poll_add, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint), sqe, fd, poll_mask)
end

function io_uring_prep_poll_multishot(sqe, fd, poll_mask)
    ccall((:io_uring_prep_poll_multishot, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint), sqe, fd, poll_mask)
end

function io_uring_prep_poll_remove(sqe, user_data)
    ccall((:io_uring_prep_poll_remove, liburing), Cvoid, (Ptr{io_uring_sqe}, __u64), sqe, user_data)
end

function io_uring_prep_poll_update(sqe, old_user_data, new_user_data, poll_mask, flags)
    ccall((:io_uring_prep_poll_update, liburing), Cvoid, (Ptr{io_uring_sqe}, __u64, __u64, Cuint, Cuint), sqe, old_user_data, new_user_data, poll_mask, flags)
end

function io_uring_prep_fsync(sqe, fd, fsync_flags)
    ccall((:io_uring_prep_fsync, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint), sqe, fd, fsync_flags)
end

function io_uring_prep_nop(sqe)
    ccall((:io_uring_prep_nop, liburing), Cvoid, (Ptr{io_uring_sqe},), sqe)
end

function io_uring_prep_timeout(sqe, ts, count, flags)
    ccall((:io_uring_prep_timeout, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{__kernel_timespec}, Cuint, Cuint), sqe, ts, count, flags)
end

function io_uring_prep_timeout_remove(sqe, user_data, flags)
    ccall((:io_uring_prep_timeout_remove, liburing), Cvoid, (Ptr{io_uring_sqe}, __u64, Cuint), sqe, user_data, flags)
end

function io_uring_prep_timeout_update(sqe, ts, user_data, flags)
    ccall((:io_uring_prep_timeout_update, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{__kernel_timespec}, __u64, Cuint), sqe, ts, user_data, flags)
end

function io_uring_prep_accept(sqe, fd, addr, addrlen, flags)
    ccall((:io_uring_prep_accept, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Ptr{socklen_t}, Cint), sqe, fd, addr, addrlen, flags)
end

function io_uring_prep_accept_direct(sqe, fd, addr, addrlen, flags, file_index)
    ccall((:io_uring_prep_accept_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Ptr{socklen_t}, Cint, Cuint), sqe, fd, addr, addrlen, flags, file_index)
end

function io_uring_prep_multishot_accept(sqe, fd, addr, addrlen, flags)
    ccall((:io_uring_prep_multishot_accept, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Ptr{socklen_t}, Cint), sqe, fd, addr, addrlen, flags)
end

function io_uring_prep_multishot_accept_direct(sqe, fd, addr, addrlen, flags)
    ccall((:io_uring_prep_multishot_accept_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Ptr{socklen_t}, Cint), sqe, fd, addr, addrlen, flags)
end

function io_uring_prep_cancel64(sqe, user_data, flags)
    ccall((:io_uring_prep_cancel64, liburing), Cvoid, (Ptr{io_uring_sqe}, __u64, Cint), sqe, user_data, flags)
end

function io_uring_prep_cancel(sqe, user_data, flags)
    ccall((:io_uring_prep_cancel, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}, Cint), sqe, user_data, flags)
end

function io_uring_prep_cancel_fd(sqe, fd, flags)
    ccall((:io_uring_prep_cancel_fd, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint), sqe, fd, flags)
end

function io_uring_prep_link_timeout(sqe, ts, flags)
    ccall((:io_uring_prep_link_timeout, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{__kernel_timespec}, Cuint), sqe, ts, flags)
end

function io_uring_prep_connect(sqe, fd, addr, addrlen)
    ccall((:io_uring_prep_connect, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, socklen_t), sqe, fd, addr, addrlen)
end

function io_uring_prep_bind(sqe, fd, addr, addrlen)
    ccall((:io_uring_prep_bind, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, socklen_t), sqe, fd, addr, addrlen)
end

function io_uring_prep_listen(sqe, fd, backlog)
    ccall((:io_uring_prep_listen, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint), sqe, fd, backlog)
end

function io_uring_prep_files_update(sqe, fds, nr_fds, offset)
    ccall((:io_uring_prep_files_update, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cint}, Cuint, Cint), sqe, fds, nr_fds, offset)
end

function io_uring_prep_fallocate(sqe, fd, mode, offset, len)
    ccall((:io_uring_prep_fallocate, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, __u64, __u64), sqe, fd, mode, offset, len)
end

function io_uring_prep_openat(sqe, dfd, path, flags, mode)
    ccall((:io_uring_prep_openat, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint, mode_t), sqe, dfd, path, flags, mode)
end

function io_uring_prep_openat_direct(sqe, dfd, path, flags, mode, file_index)
    ccall((:io_uring_prep_openat_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint, mode_t, Cuint), sqe, dfd, path, flags, mode, file_index)
end

function io_uring_prep_open(sqe, path, flags, mode)
    ccall((:io_uring_prep_open, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Cint, mode_t), sqe, path, flags, mode)
end

function io_uring_prep_open_direct(sqe, path, flags, mode, file_index)
    ccall((:io_uring_prep_open_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Cint, mode_t, Cuint), sqe, path, flags, mode, file_index)
end

function io_uring_prep_close(sqe, fd)
    ccall((:io_uring_prep_close, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint), sqe, fd)
end

function io_uring_prep_close_direct(sqe, file_index)
    ccall((:io_uring_prep_close_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cuint), sqe, file_index)
end

function io_uring_prep_read(sqe, fd, buf, nbytes, offset)
    ccall((:io_uring_prep_read, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64), sqe, fd, buf, nbytes, offset)
end

function io_uring_prep_read_multishot(sqe, fd, nbytes, offset, buf_group)
    ccall((:io_uring_prep_read_multishot, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint, __u64, Cint), sqe, fd, nbytes, offset, buf_group)
end

function io_uring_prep_write(sqe, fd, buf, nbytes, offset)
    ccall((:io_uring_prep_write, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint, __u64), sqe, fd, buf, nbytes, offset)
end

mutable struct statx end

function io_uring_prep_statx(sqe, dfd, path, flags, mask, statxbuf)
    ccall((:io_uring_prep_statx, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint, Cuint, Ptr{statx}), sqe, dfd, path, flags, mask, statxbuf)
end

function io_uring_prep_fadvise(sqe, fd, offset, len, advice)
    ccall((:io_uring_prep_fadvise, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, __u64, __u32, Cint), sqe, fd, offset, len, advice)
end

function io_uring_prep_madvise(sqe, addr, length, advice)
    ccall((:io_uring_prep_madvise, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}, __u32, Cint), sqe, addr, length, advice)
end

function io_uring_prep_fadvise64(sqe, fd, offset, len, advice)
    ccall((:io_uring_prep_fadvise64, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, __u64, off_t, Cint), sqe, fd, offset, len, advice)
end

function io_uring_prep_madvise64(sqe, addr, length, advice)
    ccall((:io_uring_prep_madvise64, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}, off_t, Cint), sqe, addr, length, advice)
end

function io_uring_prep_send(sqe, sockfd, buf, len, flags)
    ccall((:io_uring_prep_send, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint), sqe, sockfd, buf, len, flags)
end

function io_uring_prep_send_bundle(sqe, sockfd, len, flags)
    ccall((:io_uring_prep_send_bundle, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Csize_t, Cint), sqe, sockfd, len, flags)
end

function io_uring_prep_send_set_addr(sqe, dest_addr, addr_len)
    ccall((:io_uring_prep_send_set_addr, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}, __u16), sqe, dest_addr, addr_len)
end

function io_uring_prep_sendto(sqe, sockfd, buf, len, flags, addr, addrlen)
    ccall((:io_uring_prep_sendto, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint, Ptr{Cvoid}, socklen_t), sqe, sockfd, buf, len, flags, addr, addrlen)
end

function io_uring_prep_send_zc(sqe, sockfd, buf, len, flags, zc_flags)
    ccall((:io_uring_prep_send_zc, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint, Cuint), sqe, sockfd, buf, len, flags, zc_flags)
end

function io_uring_prep_send_zc_fixed(sqe, sockfd, buf, len, flags, zc_flags, buf_index)
    ccall((:io_uring_prep_send_zc_fixed, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint, Cuint, Cuint), sqe, sockfd, buf, len, flags, zc_flags, buf_index)
end

function io_uring_prep_sendmsg_zc(sqe, fd, msg, flags)
    ccall((:io_uring_prep_sendmsg_zc, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Cuint), sqe, fd, msg, flags)
end

function io_uring_prep_recv(sqe, sockfd, buf, len, flags)
    ccall((:io_uring_prep_recv, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint), sqe, sockfd, buf, len, flags)
end

function io_uring_prep_recv_multishot(sqe, sockfd, buf, len, flags)
    ccall((:io_uring_prep_recv_multishot, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cvoid}, Csize_t, Cint), sqe, sockfd, buf, len, flags)
end

function io_uring_recvmsg_validate(buf, buf_len, msgh)
    ccall((:io_uring_recvmsg_validate, liburing), Ptr{io_uring_recvmsg_out}, (Ptr{Cvoid}, Cint, Ptr{Cvoid}), buf, buf_len, msgh)
end

function io_uring_recvmsg_name(o)
    ccall((:io_uring_recvmsg_name, liburing), Ptr{Cvoid}, (Ptr{io_uring_recvmsg_out},), o)
end

function io_uring_recvmsg_cmsg_firsthdr(o, msgh)
    ccall((:io_uring_recvmsg_cmsg_firsthdr, liburing), Ptr{Cvoid}, (Ptr{io_uring_recvmsg_out}, Ptr{Cvoid}), o, msgh)
end

function io_uring_recvmsg_cmsg_nexthdr(o, msgh, cmsg)
    ccall((:io_uring_recvmsg_cmsg_nexthdr, liburing), Ptr{Cvoid}, (Ptr{io_uring_recvmsg_out}, Ptr{Cvoid}, Ptr{Cvoid}), o, msgh, cmsg)
end

function io_uring_recvmsg_payload(o, msgh)
    ccall((:io_uring_recvmsg_payload, liburing), Ptr{Cvoid}, (Ptr{io_uring_recvmsg_out}, Ptr{Cvoid}), o, msgh)
end

function io_uring_recvmsg_payload_length(o, buf_len, msgh)
    ccall((:io_uring_recvmsg_payload_length, liburing), Cuint, (Ptr{io_uring_recvmsg_out}, Cint, Ptr{Cvoid}), o, buf_len, msgh)
end

function io_uring_prep_openat2(sqe, dfd, path, how)
    ccall((:io_uring_prep_openat2, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Ptr{open_how}), sqe, dfd, path, how)
end

function io_uring_prep_openat2_direct(sqe, dfd, path, how, file_index)
    ccall((:io_uring_prep_openat2_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Ptr{open_how}, Cuint), sqe, dfd, path, how, file_index)
end

mutable struct epoll_event end

function io_uring_prep_epoll_ctl(sqe, epfd, fd, op, ev)
    ccall((:io_uring_prep_epoll_ctl, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, Ptr{epoll_event}), sqe, epfd, fd, op, ev)
end

function io_uring_prep_provide_buffers(sqe, addr, len, nr, bgid, bid)
    ccall((:io_uring_prep_provide_buffers, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cvoid}, Cint, Cint, Cint, Cint), sqe, addr, len, nr, bgid, bid)
end

function io_uring_prep_remove_buffers(sqe, nr, bgid)
    ccall((:io_uring_prep_remove_buffers, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint), sqe, nr, bgid)
end

function io_uring_prep_shutdown(sqe, fd, how)
    ccall((:io_uring_prep_shutdown, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint), sqe, fd, how)
end

function io_uring_prep_unlinkat(sqe, dfd, path, flags)
    ccall((:io_uring_prep_unlinkat, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint), sqe, dfd, path, flags)
end

function io_uring_prep_unlink(sqe, path, flags)
    ccall((:io_uring_prep_unlink, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Cint), sqe, path, flags)
end

function io_uring_prep_renameat(sqe, olddfd, oldpath, newdfd, newpath, flags)
    ccall((:io_uring_prep_renameat, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint, Ptr{Cchar}, Cuint), sqe, olddfd, oldpath, newdfd, newpath, flags)
end

function io_uring_prep_rename(sqe, oldpath, newpath)
    ccall((:io_uring_prep_rename, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Ptr{Cchar}), sqe, oldpath, newpath)
end

function io_uring_prep_sync_file_range(sqe, fd, len, offset, flags)
    ccall((:io_uring_prep_sync_file_range, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint, __u64, Cint), sqe, fd, len, offset, flags)
end

function io_uring_prep_mkdirat(sqe, dfd, path, mode)
    ccall((:io_uring_prep_mkdirat, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, mode_t), sqe, dfd, path, mode)
end

function io_uring_prep_mkdir(sqe, path, mode)
    ccall((:io_uring_prep_mkdir, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, mode_t), sqe, path, mode)
end

function io_uring_prep_symlinkat(sqe, target, newdirfd, linkpath)
    ccall((:io_uring_prep_symlinkat, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Cint, Ptr{Cchar}), sqe, target, newdirfd, linkpath)
end

function io_uring_prep_symlink(sqe, target, linkpath)
    ccall((:io_uring_prep_symlink, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Ptr{Cchar}), sqe, target, linkpath)
end

function io_uring_prep_linkat(sqe, olddfd, oldpath, newdfd, newpath, flags)
    ccall((:io_uring_prep_linkat, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Cint, Ptr{Cchar}, Cint), sqe, olddfd, oldpath, newdfd, newpath, flags)
end

function io_uring_prep_link(sqe, oldpath, newpath, flags)
    ccall((:io_uring_prep_link, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Ptr{Cchar}, Cint), sqe, oldpath, newpath, flags)
end

function io_uring_prep_msg_ring_cqe_flags(sqe, fd, len, data, flags, cqe_flags)
    ccall((:io_uring_prep_msg_ring_cqe_flags, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint, __u64, Cuint, Cuint), sqe, fd, len, data, flags, cqe_flags)
end

function io_uring_prep_msg_ring(sqe, fd, len, data, flags)
    ccall((:io_uring_prep_msg_ring, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint, __u64, Cuint), sqe, fd, len, data, flags)
end

function io_uring_prep_msg_ring_fd(sqe, fd, source_fd, target_fd, data, flags)
    ccall((:io_uring_prep_msg_ring_fd, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, __u64, Cuint), sqe, fd, source_fd, target_fd, data, flags)
end

function io_uring_prep_msg_ring_fd_alloc(sqe, fd, source_fd, data, flags)
    ccall((:io_uring_prep_msg_ring_fd_alloc, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, __u64, Cuint), sqe, fd, source_fd, data, flags)
end

function io_uring_prep_getxattr(sqe, name, value, path, len)
    ccall((:io_uring_prep_getxattr, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Ptr{Cchar}, Ptr{Cchar}, Cuint), sqe, name, value, path, len)
end

function io_uring_prep_setxattr(sqe, name, value, path, flags, len)
    ccall((:io_uring_prep_setxattr, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{Cchar}, Ptr{Cchar}, Ptr{Cchar}, Cint, Cuint), sqe, name, value, path, flags, len)
end

function io_uring_prep_fgetxattr(sqe, fd, name, value, len)
    ccall((:io_uring_prep_fgetxattr, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Ptr{Cchar}, Cuint), sqe, fd, name, value, len)
end

function io_uring_prep_fsetxattr(sqe, fd, name, value, flags, len)
    ccall((:io_uring_prep_fsetxattr, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Ptr{Cchar}, Ptr{Cchar}, Cint, Cuint), sqe, fd, name, value, flags, len)
end

function io_uring_prep_socket(sqe, domain, type, protocol, flags)
    ccall((:io_uring_prep_socket, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, Cuint), sqe, domain, type, protocol, flags)
end

function io_uring_prep_socket_direct(sqe, domain, type, protocol, file_index, flags)
    ccall((:io_uring_prep_socket_direct, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, Cuint, Cuint), sqe, domain, type, protocol, file_index, flags)
end

function io_uring_prep_socket_direct_alloc(sqe, domain, type, protocol, flags)
    ccall((:io_uring_prep_socket_direct_alloc, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, Cuint), sqe, domain, type, protocol, flags)
end

function io_uring_prep_cmd_sock(sqe, cmd_op, fd, level, optname, optval, optlen)
    ccall((:io_uring_prep_cmd_sock, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cint, Cint, Cint, Ptr{Cvoid}, Cint), sqe, cmd_op, fd, level, optname, optval, optlen)
end

function io_uring_prep_waitid(sqe, idtype, id, infop, options, flags)
    ccall((:io_uring_prep_waitid, liburing), Cvoid, (Ptr{io_uring_sqe}, idtype_t, id_t, Ptr{siginfo_t}, Cint, Cuint), sqe, idtype, id, infop, options, flags)
end

function io_uring_prep_futex_wake(sqe, futex, val, mask, futex_flags, flags)
    ccall((:io_uring_prep_futex_wake, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{UInt32}, UInt64, UInt64, UInt32, Cuint), sqe, futex, val, mask, futex_flags, flags)
end

function io_uring_prep_futex_wait(sqe, futex, val, mask, futex_flags, flags)
    ccall((:io_uring_prep_futex_wait, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{UInt32}, UInt64, UInt64, UInt32, Cuint), sqe, futex, val, mask, futex_flags, flags)
end

function io_uring_prep_futex_waitv(sqe, futex, nr_futex, flags)
    ccall((:io_uring_prep_futex_waitv, liburing), Cvoid, (Ptr{io_uring_sqe}, Ptr{futex_waitv}, UInt32, Cuint), sqe, futex, nr_futex, flags)
end

function io_uring_prep_fixed_fd_install(sqe, fd, flags)
    ccall((:io_uring_prep_fixed_fd_install, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, Cuint), sqe, fd, flags)
end

function io_uring_prep_cmd_discard(sqe, fd, offset, nbytes)
    ccall((:io_uring_prep_cmd_discard, liburing), Cvoid, (Ptr{io_uring_sqe}, Cint, UInt64, UInt64), sqe, fd, offset, nbytes)
end

function io_uring_sq_ready(ring)
    ccall((:io_uring_sq_ready, liburing), Cuint, (Ptr{io_uring},), ring)
end

function io_uring_sq_space_left(ring)
    ccall((:io_uring_sq_space_left, liburing), Cuint, (Ptr{io_uring},), ring)
end

function io_uring_sqring_wait(ring)
    ccall((:io_uring_sqring_wait, liburing), Cint, (Ptr{io_uring},), ring)
end

function io_uring_cq_ready(ring)
    ccall((:io_uring_cq_ready, liburing), Cuint, (Ptr{io_uring},), ring)
end

function io_uring_cq_has_overflow(ring)
    ccall((:io_uring_cq_has_overflow, liburing), Bool, (Ptr{io_uring},), ring)
end

function io_uring_cq_eventfd_enabled(ring)
    ccall((:io_uring_cq_eventfd_enabled, liburing), Bool, (Ptr{io_uring},), ring)
end

function io_uring_cq_eventfd_toggle(ring, enabled)
    ccall((:io_uring_cq_eventfd_toggle, liburing), Cint, (Ptr{io_uring}, Bool), ring, enabled)
end

function io_uring_wait_cqe_nr(ring, cqe_ptr, wait_nr)
    ccall((:io_uring_wait_cqe_nr, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Cuint), ring, cqe_ptr, wait_nr)
end

function __io_uring_peek_cqe(ring, cqe_ptr, nr_available)
    ccall((:__io_uring_peek_cqe, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}, Ptr{Cuint}), ring, cqe_ptr, nr_available)
end

function io_uring_peek_cqe(ring, cqe_ptr)
    ccall((:io_uring_peek_cqe, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}), ring, cqe_ptr)
end

function io_uring_wait_cqe(ring, cqe_ptr)
    ccall((:io_uring_wait_cqe, liburing), Cint, (Ptr{io_uring}, Ptr{Ptr{io_uring_cqe}}), ring, cqe_ptr)
end

function _io_uring_get_sqe(ring)
    ccall((:_io_uring_get_sqe, liburing), Ptr{io_uring_sqe}, (Ptr{io_uring},), ring)
end

function io_uring_buf_ring_mask(ring_entries)
    ccall((:io_uring_buf_ring_mask, liburing), Cint, (__u32,), ring_entries)
end

function io_uring_buf_ring_init(br)
    ccall((:io_uring_buf_ring_init, liburing), Cvoid, (Ptr{io_uring_buf_ring},), br)
end

function io_uring_buf_ring_add(br, addr, len, bid, mask, buf_offset)
    ccall((:io_uring_buf_ring_add, liburing), Cvoid, (Ptr{io_uring_buf_ring}, Ptr{Cvoid}, Cuint, Cushort, Cint, Cint), br, addr, len, bid, mask, buf_offset)
end

function io_uring_buf_ring_advance(br, count)
    ccall((:io_uring_buf_ring_advance, liburing), Cvoid, (Ptr{io_uring_buf_ring}, Cint), br, count)
end

function __io_uring_buf_ring_cq_advance(ring, br, cq_count, buf_count)
    ccall((:__io_uring_buf_ring_cq_advance, liburing), Cvoid, (Ptr{io_uring}, Ptr{io_uring_buf_ring}, Cint, Cint), ring, br, cq_count, buf_count)
end

function io_uring_buf_ring_cq_advance(ring, br, count)
    ccall((:io_uring_buf_ring_cq_advance, liburing), Cvoid, (Ptr{io_uring}, Ptr{io_uring_buf_ring}, Cint), ring, br, count)
end

function io_uring_buf_ring_available(ring, br, bgid)
    ccall((:io_uring_buf_ring_available, liburing), Cint, (Ptr{io_uring}, Ptr{io_uring_buf_ring}, Cushort), ring, br, bgid)
end

function io_uring_get_sqe(ring)
    ccall((:io_uring_get_sqe, liburing), Ptr{io_uring_sqe}, (Ptr{io_uring},), ring)
end

function io_uring_mlock_size(entries, flags)
    ccall((:io_uring_mlock_size, liburing), Cssize_t, (Cuint, Cuint), entries, flags)
end

function io_uring_mlock_size_params(entries, p)
    ccall((:io_uring_mlock_size_params, liburing), Cssize_t, (Cuint, Ptr{io_uring_params}), entries, p)
end

function io_uring_major_version()
    ccall((:io_uring_major_version, liburing), Cint, ())
end

function io_uring_minor_version()
    ccall((:io_uring_minor_version, liburing), Cint, ())
end

function io_uring_check_version(major, minor)
    ccall((:io_uring_check_version, liburing), Bool, (Cint, Cint), major, minor)
end

struct var"##Ctag#292"
    si_pid::__pid_t
    si_uid::__uid_t
end
function Base.getproperty(x::Ptr{var"##Ctag#292"}, f::Symbol)
    f === :si_pid && return Ptr{__pid_t}(x + 0)
    f === :si_uid && return Ptr{__uid_t}(x + 4)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#292", f::Symbol)
    r = Ref{var"##Ctag#292"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#292"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#292"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


struct var"##Ctag#293"
    si_tid::Cint
    si_overrun::Cint
    si_sigval::sigval_t
end
function Base.getproperty(x::Ptr{var"##Ctag#293"}, f::Symbol)
    f === :si_tid && return Ptr{Cint}(x + 0)
    f === :si_overrun && return Ptr{Cint}(x + 4)
    f === :si_sigval && return Ptr{sigval_t}(x + 8)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#293", f::Symbol)
    r = Ref{var"##Ctag#293"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#293"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#293"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


struct var"##Ctag#294"
    si_pid::__pid_t
    si_uid::__uid_t
    si_sigval::sigval_t
end
function Base.getproperty(x::Ptr{var"##Ctag#294"}, f::Symbol)
    f === :si_pid && return Ptr{__pid_t}(x + 0)
    f === :si_uid && return Ptr{__uid_t}(x + 4)
    f === :si_sigval && return Ptr{sigval_t}(x + 8)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#294", f::Symbol)
    r = Ref{var"##Ctag#294"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#294"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#294"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


struct var"##Ctag#295"
    si_pid::__pid_t
    si_uid::__uid_t
    si_status::Cint
    si_utime::__clock_t
    si_stime::__clock_t
end
function Base.getproperty(x::Ptr{var"##Ctag#295"}, f::Symbol)
    f === :si_pid && return Ptr{__pid_t}(x + 0)
    f === :si_uid && return Ptr{__uid_t}(x + 4)
    f === :si_status && return Ptr{Cint}(x + 8)
    f === :si_utime && return Ptr{__clock_t}(x + 16)
    f === :si_stime && return Ptr{__clock_t}(x + 24)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#295", f::Symbol)
    r = Ref{var"##Ctag#295"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#295"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#295"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


struct var"##Ctag#296"
    si_addr::Ptr{Cvoid}
end
function Base.getproperty(x::Ptr{var"##Ctag#296"}, f::Symbol)
    f === :si_addr && return Ptr{Ptr{Cvoid}}(x + 0)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#296", f::Symbol)
    r = Ref{var"##Ctag#296"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#296"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#296"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


struct var"##Ctag#297"
    si_band::Clong
    si_fd::Cint
end
function Base.getproperty(x::Ptr{var"##Ctag#297"}, f::Symbol)
    f === :si_band && return Ptr{Clong}(x + 0)
    f === :si_fd && return Ptr{Cint}(x + 8)
    return getfield(x, f)
end

function Base.getproperty(x::var"##Ctag#297", f::Symbol)
    r = Ref{var"##Ctag#297"}(x)
    ptr = Base.unsafe_convert(Ptr{var"##Ctag#297"}, r)
    fptr = getproperty(ptr, f)
    GC.@preserve r unsafe_load(fptr)
end

function Base.setproperty!(x::Ptr{var"##Ctag#297"}, f::Symbol, v)
    unsafe_store!(getproperty(x, f), v)
end


const FUTEX_32 = 2

const FUTEX_WAITV_MAX = 128

# const BLOCK_URING_CMD_DISCARD - removed (requires _IO macro)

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

const IO_URING_VERSION_MAJOR = 2

const IO_URING_VERSION_MINOR = 8

# Skipping MacroDefinition: IOURINGINLINE static inline

const __NR_io_uring_setup = 425

const __NR_io_uring_enter = 426

const __NR_io_uring_register = 427

const LIBURING_UDATA_TIMEOUT = typemax(UInt64)

# exports
const PREFIXES = ["io_uring"]
for name in names(@__MODULE__; all=true), prefix in PREFIXES
    if startswith(string(name), prefix)
        @eval export $name
    end
end

end # module
