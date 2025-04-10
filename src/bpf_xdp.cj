package cangjie_libbpf


public const XDP_FLAGS_UPDATE_IF_NOEXIST: UInt32 = 1 << 0

@C
public struct bpf_xdp_attach_opts {
    public var sz: UIntNative = 0
    public var old_prog_fd: Int32 = 0
}

foreign func bpf_xdp_attach(ifindex: Int32, prog_fd: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32
foreign func bpf_xdp_detach(ifindex: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32


public func cj_bpf_xdp_attach(ifindex: Int32, prog_fd: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32 {
    return unsafe { bpf_xdp_attach(ifindex, prog_fd, flags, opts) }
}

public func cj_bpf_xdp_detach(ifindex: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32 {
    return unsafe { bpf_xdp_detach(ifindex, flags, opts) }
}