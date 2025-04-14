package cangjie_libbpf

public const BPF_TC_INGRESS: UInt32 = 1 << 0
public const BPF_TC_EGRESS: UInt32 = 1 << 1
public const BPF_TC_CUSTOM: UInt32 = 1 << 2

@C
public struct bpf_tc_hook {
    public var sz: UIntNative = sizeOf<bpf_tc_hook>()
    public var ifindex: Int32 = 0
    public var attach_point: UInt32 = 0
    public var parent: UInt32 = 0
}

@C
public struct bpf_tc_opts {
    public var sz: UIntNative = sizeOf<bpf_tc_opts>()
    public var prog_fd: Int32 = 0
    public var flags: UInt32 = 0
    public var prog_id: UInt32 = 0
    public var handle: UInt32 = 0
    public var priority: UInt32 = 0
}

foreign func bpf_tc_hook_create(hook: CPointer<bpf_tc_hook>): Int32
foreign func bpf_tc_hook_destroy(hook: CPointer<bpf_tc_hook>): Int32

foreign func bpf_tc_attach(hook: CPointer<bpf_tc_hook>, opts: CPointer<bpf_tc_opts>): Int32
foreign func bpf_tc_detach(hook: CPointer<bpf_tc_hook>, opts: CPointer<bpf_tc_opts>): Int32

public func cj_bpf_tc_hook_create(hook: CPointer<bpf_tc_hook>): Int32 {
    return unsafe { bpf_tc_hook_create(hook) }
}

public func cj_bpf_tc_hook_destroy(hook: CPointer<bpf_tc_hook>): Int32 {
    return unsafe { bpf_tc_hook_destroy(hook) }
}

public func cj_bpf_tc_attach(hook: CPointer<bpf_tc_hook>, opts: CPointer<bpf_tc_opts>): Int32 {
    return unsafe { bpf_tc_attach(hook, opts) }
}

public func cj_bpf_tc_detach(hook: CPointer<bpf_tc_hook>, opts: CPointer<bpf_tc_opts>): Int32 {
    return unsafe { bpf_tc_detach(hook, opts) }
}

