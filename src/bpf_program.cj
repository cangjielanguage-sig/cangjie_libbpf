package cangjie_libbpf


@C
public struct bpf_uprobe_opts {
    public var sz: UIntNative = sizeOf<bpf_uprobe_opts>()
    public var ref_ctr_offset: UIntNative = 0
    public var bpf_cookie: UInt64 = 0
    public var retprobe: Bool = false
    public var func_name: CString = EMPTY_STRING
    public var attach_mode: UInt8 = 0
}

@C
public struct bpf_usdt_opts {
    public var sz: UIntNative = sizeOf<bpf_usdt_opts>()
    public var usdt_cookie: UInt64 = 0
}


foreign func bpf_program__fd(prog: VoidPointer): Int32
foreign func bpf_program__attach(prog: VoidPointer): VoidPointer
foreign func bpf_program__attach_uprobe_opts(prog: VoidPointer, pid: Int32, binary_path: CString, 
    func_offset: UIntNative, opts: CPointer<bpf_uprobe_opts>): VoidPointer
foreign func bpf_program__attach_usdt(prog: VoidPointer, pid: Int32, binary_path: CString, 
    usdt_provider: CString, usdt_name: CString, opts: CPointer<bpf_usdt_opts>): VoidPointer

foreign func bpf_program__attach_cgroup(prog: VoidPointer, cgroup_fd: Int32): VoidPointer

foreign func bpf_program__pin(prog: VoidPointer, path: CString): Int32
foreign func bpf_program__unpin(prog: VoidPointer, path: CString): Int32


public func cj_bpf_program__fd(prog: VoidPointer): Int32 {
    return unsafe { bpf_program__fd(prog) }
}

public func cj_bpf_program__attach(prog: VoidPointer): VoidPointer {
    return unsafe { bpf_program__attach(prog) }
}

public func cj_bpf_program__attach_uprobe_opts(prog: VoidPointer, pid: Int32, binary_path: String, func_offset: UIntNative, opts: bpf_uprobe_opts): VoidPointer {
    let SIZE_OF_BPF_UPROBE_OPTS: UIntNative = sizeOf<bpf_uprobe_opts>()
    let ptr1 = unsafe { malloc(SIZE_OF_BPF_UPROBE_OPTS) }
    unsafe { memset(ptr1, 0, SIZE_OF_BPF_UPROBE_OPTS) }
    let p_opts = CPointer<bpf_uprobe_opts>(ptr1)
    return unsafe {
        p_opts.write(opts)
        // memset(ptr1 + 41, 0, 7)
        var p = LibC.mallocCString(binary_path)
        var ret = bpf_program__attach_uprobe_opts(prog, pid, p, func_offset, p_opts)
        LibC.free(p)
        free(ptr1)
        ret
    }
}

public func cj_bpf_program__attach_usdt(prog: VoidPointer, pid: Int32, binary_path: String, usdt_provider: String, usdt_name: String, opts: bpf_usdt_opts): VoidPointer {
    let SIZE_OF_BPF_USDT_OPTS: UIntNative = sizeOf<bpf_usdt_opts>()
    let ptr1 = unsafe { malloc(SIZE_OF_BPF_USDT_OPTS) }
    unsafe { memset(ptr1, 0, SIZE_OF_BPF_USDT_OPTS) }
    let p_opts = CPointer<bpf_usdt_opts>(ptr1)
    return unsafe {
        p_opts.write(opts)
        var p1 = LibC.mallocCString(binary_path)
        var p2 = LibC.mallocCString(usdt_provider)
        var p3 = LibC.mallocCString(usdt_name)
        var ret = bpf_program__attach_usdt(prog, pid, p1, p2, p3, p_opts)
        LibC.free(p1)
        LibC.free(p2)
        LibC.free(p3)
        free(ptr1)
        ret
    }
}

public func cj_bpf_program__attach_cgroup(prog: VoidPointer, cgroup_fd: Int32): VoidPointer {
    return unsafe { bpf_program__attach_cgroup(prog, cgroup_fd) }
}

public func cj_bpf_program__pin(prog: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_program__pin(prog, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_program__unpin(prog: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_program__unpin(prog, p)
        LibC.free(p)
        ret
    }
}