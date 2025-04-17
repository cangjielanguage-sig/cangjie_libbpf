package cangjie_libbpf


foreign func bpf_map__update_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__lookup_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__delete_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__get_next_key(map: VoidPointer, cur_key: VoidPointer, next_key: VoidPointer, key_sz: UIntNative): Int32

foreign func bpf_map__set_pin_path(map: VoidPointer, path: CString): Int32
foreign func bpf_map__pin_path(map: VoidPointer): CString
foreign func bpf_map__is_pinned(map: VoidPointer): Bool
foreign func bpf_map__pin(map: VoidPointer, path: CString): Int32
foreign func bpf_map__unpin(map: VoidPointer, path: CString): Int32

foreign func bpf_map__fd(map: VoidPointer): Int32


public func cj_bpf_map__update_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__update_elem(map, key, key_sz, value, value_sz, flags) }
}

public func cj_bpf_map__lookup_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__lookup_elem(map, key, key_sz, value, value_sz, flags) }
}

public func cj_bpf_map__delete_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, flags: UInt64): Int32 {
    return unsafe { bpf_map__delete_elem(map, key, key_sz, flags) }
}

public func cj_bpf_map__get_next_key(map: VoidPointer, cur_key: VoidPointer, next_key: VoidPointer, key_sz: UIntNative): Int32 {
    return unsafe { bpf_map__get_next_key(map, cur_key, next_key, key_sz) }
}

public func cj_bpf_map__set_pin_path(map: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_map__set_pin_path(map, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_map__pin_path(map: VoidPointer): String {
    return unsafe {
        bpf_map__pin_path(map).toString()
    }
}

public func cj_bpf_map__is_pinned(map: VoidPointer): Bool {
    return unsafe { bpf_map__is_pinned(map) }
}

public func cj_bpf_map__pin(map: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_map__pin(map, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_map__unpin(map: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_map__unpin(map, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_map__fd(map: VoidPointer): Int32 {
    return unsafe { bpf_map__fd(map) }
}