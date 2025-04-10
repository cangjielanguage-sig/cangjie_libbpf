package cangjie_libbpf


foreign func bpf_object__open(path: CString): VoidPointer
foreign func bpf_object__close(obj: VoidPointer): Unit
foreign func bpf_object__load(obj: VoidPointer): Int32
foreign func bpf_object__find_program_by_name(obj: VoidPointer, name: CString): VoidPointer
foreign func bpf_object__find_map_by_name(obj: VoidPointer, name: CString): VoidPointer


public func cj_bpf_object__open(path: String): VoidPointer {
    return unsafe {
        var p = LibC.mallocCString(path)
        var obj = bpf_object__open(p)
        LibC.free(p)
        obj
    }
}

public func cj_bpf_object__close(obj: VoidPointer): Unit {
    return unsafe { bpf_object__close(obj) }
}

public func cj_bpf_object__load(obj: VoidPointer): Int32 {
    return unsafe { bpf_object__load(obj) }
}

public func cj_bpf_object__find_program_by_name(obj: VoidPointer, name: String): VoidPointer {
    return unsafe {
        var p = LibC.mallocCString(name)
        var prog = bpf_object__find_program_by_name(obj, p)
        LibC.free(p)
        prog
    }
}

public func cj_bpf_object__find_map_by_name(obj: VoidPointer, name: String): VoidPointer {
    return unsafe {
        var p = LibC.mallocCString(name)
        var map = bpf_object__find_map_by_name(obj, p)
        LibC.free(p)
        map
    }
}