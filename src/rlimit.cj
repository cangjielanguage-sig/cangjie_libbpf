package cangjie_libbpf

public const RLIMIT_MEMLOCK: UInt32 = 8

@C
public struct rlimit {
    public var rlim_cur: UInt64 = 0
    public var rlim_max: UInt64 = 0
}

foreign func setrlimit(resource: UInt32, rlim: CPointer<rlimit>): Int32

public func cj_setrlimit(resource: UInt32, rlim: rlimit): Int32 {
    let SIZE_OF_RLIMIT: UIntNative = 16
    let ptr1 = unsafe { malloc(SIZE_OF_RLIMIT) }
    let prlimit = CPointer<rlimit>(ptr1)
    return unsafe {
        prlimit.write(rlim)
        let ret = setrlimit(resource, prlimit)
        free(ptr1)
        ret
    }
}
