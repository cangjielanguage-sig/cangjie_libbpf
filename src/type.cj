package cangjie_libbpf


type VoidPointer = CPointer<Unit>
let NULL = VoidPointer()
let EMPTY_STRING = CString(CPointer<UInt8>())

