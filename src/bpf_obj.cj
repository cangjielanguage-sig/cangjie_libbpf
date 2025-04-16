package cangjie_libbpf

@C
public struct bpf_obj_pin_opts_t {
    public var sz: UIntNative = sizeOf<bpf_obj_pin_opts_t>()
    public var file_flags: UInt32 = 0
    public var path_fd: Int32 = 0
}

foreign func bpf_obj_pin(fd: Int32, pathname: CString): Int32
foreign func bpf_obj_pin_opts(fd: Int32, pathname: CString, opts: CPointer<bpf_obj_pin_opts_t>): Int32


public func cj_bpf_obj_pin(fd: Int32, pathname: String): Int32 {
    return unsafe {
        var p = LibC.mallocCString(pathname)
        var ret = bpf_obj_pin(fd, p)
        LibC.free(p)
        ret
    }
}

public func cj_bpf_obj_pin_opts(fd: Int32, pathname: String, opts: bpf_obj_pin_opts_t): Int32 {
    let SIZE_OF_BPF_OBJ_PIN_OPTS_T: UIntNative = sizeOf<bpf_obj_pin_opts_t>()
    let ptr1 = unsafe { malloc(SIZE_OF_BPF_OBJ_PIN_OPTS_T) }
    unsafe { memset(ptr1, 0, SIZE_OF_BPF_OBJ_PIN_OPTS_T) }
    let p_opts = CPointer<bpf_obj_pin_opts_t>(ptr1)
    return unsafe {
        p_opts.write(opts)
        var p = LibC.mallocCString(pathname)
        var ret = bpf_obj_pin_opts(fd, p, p_opts)
        LibC.free(p)
        free(ptr1)
        ret
    }
}
