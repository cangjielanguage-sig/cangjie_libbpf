package cangjie_libbpf

public const XDP_FLAGS_UPDATE_IF_NOEXIST: UInt32 = 1 << 0

@C
public struct bpf_xdp_attach_opts {
    public var sz: UIntNative = 0
    public var old_prog_fd: Int32 = 0
}


foreign func libbpf_major_version(): UInt32
foreign func libbpf_minor_version(): UInt32
foreign func libbpf_version_string(): CString


foreign func bpf_object__open(path: CString): CPointer<Unit>
foreign func bpf_object__close(obj: CPointer<Unit>): Unit
foreign func bpf_object__load(obj: CPointer<Unit>): Int32
foreign func bpf_object__find_program_by_name(obj: CPointer<Unit>, name: CString): CPointer<Unit>
foreign func bpf_object__find_map_by_name(obj: CPointer<Unit>, name: CString): CPointer<Unit>

foreign func bpf_program__fd(prog: CPointer<Unit>): Int32
foreign func bpf_xdp_attach(ifindex: Int32, prog_fd: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32
foreign func bpf_xdp_detach(ifindex: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32

foreign func bpf_map__update_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, value: CPointer<Unit>, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__lookup_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, value: CPointer<Unit>, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__delete_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__get_next_key(map: CPointer<Unit>, cur_key: CPointer<Unit>, next_key: CPointer<Unit>, key_sz: UIntNative): Int32

public func cj_libbpf_major_version(): UInt32 {
    return unsafe { libbpf_major_version() }
}

public func cj_libbpf_minor_version(): UInt32 {
    return unsafe { libbpf_minor_version() }
}

public func cj_libbpf_version_string(): String {
    return unsafe { libbpf_version_string().toString() }
}

public func cj_bpf_object__open(path: String): CPointer<Unit> {
    return unsafe {
        var p = LibC.mallocCString(path)
        var obj = bpf_object__open(p)
        LibC.free(p)
        obj
    }
}

public func cj_bpf_object__close(obj: CPointer<Unit>): Unit {
    return unsafe { bpf_object__close(obj) }
}

public func cj_bpf_object__load(obj: CPointer<Unit>): Int32 {
    return unsafe { bpf_object__load(obj) }
}

public func cj_bpf_object__find_program_by_name(obj: CPointer<Unit>, name: String): CPointer<Unit> {
    return unsafe {
        var p = LibC.mallocCString(name)
        var prog = bpf_object__find_program_by_name(obj, p)
        LibC.free(p)
        prog
    }
}

public func cj_bpf_object__find_map_by_name(obj: CPointer<Unit>, name: String): CPointer<Unit> {
    return unsafe {
        var p = LibC.mallocCString(name)
        var map = bpf_object__find_map_by_name(obj, p)
        LibC.free(p)
        map
    }
}

public func cj_bpf_program__fd(prog: CPointer<Unit>): Int32 {
    return unsafe { bpf_program__fd(prog) }
}

public func cj_bpf_xdp_attach(ifindex: Int32, prog_fd: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32 {
    return unsafe { bpf_xdp_attach(ifindex, prog_fd, flags, opts) }
}

public func cj_bpf_xdp_detach(ifindex: Int32, flags: UInt32, opts: CPointer<bpf_xdp_attach_opts>): Int32 {
    return unsafe { bpf_xdp_detach(ifindex, flags, opts) }
}

public func cj_bpf_map__update_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, value: CPointer<Unit>, value_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__update_elem(map, key, key_sz, value, value_sz, flags) }
}

public func cj_bpf_map__lookup_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, value: CPointer<Unit>, value_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__lookup_elem(map, key, key_sz, value, value_sz, flags) }
}

public func cj_bpf_map__delete_elem(map: CPointer<Unit>, key: CPointer<Unit>, key_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__delete_elem(map, key, key_sz, flags) }
}

public func cj_bpf_map__get_next_key(map: CPointer<Unit>, cur_key: CPointer<Unit>, next_key: CPointer<Unit>, key_sz: UIntNative): Int32 {
    return unsafe { bpf_map__get_next_key(map, cur_key, next_key, key_sz) }
}
