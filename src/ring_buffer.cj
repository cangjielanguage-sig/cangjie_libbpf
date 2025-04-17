package cangjie_libbpf


@C
public struct ring_buffer_opts {
    public var sz: UIntNative = sizeOf<ring_buffer_opts>()
}

foreign func ring_buffer__new(map_fd: Int32, 
    sample_cb: CFunc<(ctx: VoidPointer, data: VoidPointer, size: UIntNative) -> Int32>,
    ctx: VoidPointer, opts: CPointer<ring_buffer_opts>): VoidPointer

foreign func ring_buffer__free(rb: VoidPointer): Unit

foreign func ring_buffer__poll(rb: VoidPointer, timeout_ms: Int32): Int32


public func cj_ring_buffer__new(map_fd: Int32,
    sample_cb: CFunc<(ctx: VoidPointer, data: VoidPointer, size: UIntNative) -> Int32>,
    ctx: VoidPointer, opts: ring_buffer_opts): VoidPointer {
        
    let SIZE_OF_RING_BUFFER_OPTS: UIntNative = sizeOf<ring_buffer_opts>()
    let ptr1 = unsafe { malloc(SIZE_OF_RING_BUFFER_OPTS) }
    unsafe { memset(ptr1, 0, SIZE_OF_RING_BUFFER_OPTS) }
    let p_opts = CPointer<ring_buffer_opts>(ptr1)
    return unsafe {
        p_opts.write(opts)
        var ret = ring_buffer__new(map_fd, sample_cb, ctx, p_opts)
        free(ptr1)
        ret
    }
}

public func cj_ring_buffer__free(rb: VoidPointer): Unit {
    return unsafe { ring_buffer__free(rb) }
}

public func cj_ring_buffer__poll(rb: VoidPointer, timeout_ms: Int32): Int32 {
    return unsafe { ring_buffer__poll(rb, timeout_ms) }
}