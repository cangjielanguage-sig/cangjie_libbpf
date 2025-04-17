package cangjie_libbpf


@C
public struct perf_buffer_opts {
    public var sz: UIntNative = sizeOf<perf_buffer_opts>()
    public var sample_period: UInt32 = 0    
}

foreign func perf_buffer__new(map_fd: Int32, page_cnt: UIntNative, 
    sample_cb: CFunc<(ctx: VoidPointer, cpu: Int32, data: VoidPointer, size: UInt32) -> Unit>, 
    lost_cb: CFunc<(ctx: VoidPointer, cpu: Int32, cnt: UInt64) -> Unit>, 
    ctx: VoidPointer, opts: CPointer<perf_buffer_opts>): VoidPointer

foreign func perf_buffer__free(pb: VoidPointer): Unit

foreign func perf_buffer__poll(pb: VoidPointer, timeout_ms: Int32): Int32


public func cj_perf_buffer__new(map_fd: Int32, page_cnt: UIntNative,
    sample_cb: CFunc<(ctx: VoidPointer, cpu: Int32, data: VoidPointer, size: UInt32) -> Unit>,
    lost_cb: CFunc<(ctx: VoidPointer, cpu: Int32, cnt: UInt64) -> Unit>,
    ctx: VoidPointer, opts: perf_buffer_opts): VoidPointer {

        let SIZE_OF_PERF_BUFFER_OPTS: UIntNative = sizeOf<perf_buffer_opts>()
        let ptr1 = unsafe { malloc(SIZE_OF_PERF_BUFFER_OPTS) }
        unsafe { memset(ptr1, 0, SIZE_OF_PERF_BUFFER_OPTS) }
        let p_opts = CPointer<perf_buffer_opts>(ptr1)
        return unsafe {
            p_opts.write(opts)
            memset(ptr1 + 12, 0, 4)
            var ret = perf_buffer__new(map_fd, page_cnt, sample_cb, lost_cb, ctx, p_opts)
            free(ptr1)
            ret
        }
}

public func cj_perf_buffer__free(pb: VoidPointer): Unit {
    return unsafe { perf_buffer__free(pb) }
}

public func cj_perf_buffer__poll(pb: VoidPointer, timeout_ms: Int32): Int32 {
    return unsafe { perf_buffer__poll(pb, timeout_ms) }
}
