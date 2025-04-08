package cangjie_libbpf

foreign func malloc(size: UIntNative): CPointer<Int8>
foreign func free(ptr: CPointer<Int8>): Unit

