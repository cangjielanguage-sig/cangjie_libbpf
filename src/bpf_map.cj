package cangjie_libbpf


foreign func bpf_map__update_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__lookup_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, value: VoidPointer, value_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__delete_elem(map: VoidPointer, key: VoidPointer, key_sz: UIntNative, flags: UInt64): Int32
foreign func bpf_map__get_next_key(map: VoidPointer, cur_key: VoidPointer, next_key: VoidPointer, key_sz: UIntNative): Int32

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