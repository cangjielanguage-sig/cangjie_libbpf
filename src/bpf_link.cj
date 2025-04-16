package cangjie_libbpf

foreign func bpf_link__destroy(link: VoidPointer): Int32
foreign func bpf_link__pin_path(link: VoidPointer): CString
foreign func bpf_link__pin(link: VoidPointer, path: CString): Int32
foreign func bpf_link__unpin(link: VoidPointer): Int32


public func cj_bpf_link__destroy(link: VoidPointer): Int32 {
    return unsafe { bpf_link__destroy(link) }
}

public func cj_bpf_link__pin_path(link: VoidPointer): String {
    return unsafe {
        bpf_link__pin_path(link).toString()
    }
}

public func cj_bpf_link__pin(link: VoidPointer, path: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(path)
        var ret = bpf_link__pin(link, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_link__unpin(link: VoidPointer): Int32 {
    return unsafe { bpf_link__unpin(link) }
}