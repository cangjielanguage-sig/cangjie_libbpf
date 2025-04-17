package cangjie_libbpf


public type VoidPointer = CPointer<Unit>
public let NULL = VoidPointer()
public let EMPTY_STRING = CString(CPointer<UInt8>())

