package cangjie_libbpf


foreign func libbpf_major_version(): UInt32
foreign func libbpf_minor_version(): UInt32
foreign func libbpf_version_string(): CString


public func cj_libbpf_major_version(): UInt32 {
    return unsafe { libbpf_major_version() }
}

public func cj_libbpf_minor_version(): UInt32 {
    return unsafe { libbpf_minor_version() }
}

public func cj_libbpf_version_string(): String {
    return unsafe { libbpf_version_string().toString() }
}
