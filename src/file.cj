package cangjie_libbpf


public const O_RDONLY: Int32 = 0

foreign func open(pathname: CString, flags: Int32): Int32

public func cj_open(pathname: String, flags: Int32): Int32 {
    return unsafe {
        let p = LibC.mallocCString(pathname)
        var ret = open(p, flags)
        LibC.free(p)
        ret
    }
}
