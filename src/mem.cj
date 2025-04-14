package cangjie_libbpf

foreign func malloc(size: UIntNative): VoidPointer
foreign func free(ptr: VoidPointer): Unit

foreign func memset(ptr: VoidPointer, value: Int32, num: UIntNative): VoidPointer
