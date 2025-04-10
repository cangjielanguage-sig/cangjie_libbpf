package cangjie_libbpf

foreign func bpf_link__destroy(link: VoidPointer): Int32

public func cj_bpf_link__destroy(link: VoidPointer): Int32 {
    return unsafe { bpf_link__destroy(link) }
}