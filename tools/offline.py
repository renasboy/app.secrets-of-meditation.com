"""Restrict a Linux voice rendering process to local data, before importing ML libraries."""
import ctypes as c
import errno
import socket


def block_network():
    # The filter applies to the current process and its future workers. Fail closed.
    lib = c.CDLL("libseccomp.so.2")
    lib.seccomp_init.argtypes = [c.c_uint32]
    lib.seccomp_init.restype = c.c_void_p
    lib.seccomp_release.argtypes = [c.c_void_p]
    lib.seccomp_release.restype = None
    lib.seccomp_syscall_resolve_name.argtypes = [c.c_char_p]
    lib.seccomp_rule_add.argtypes = [c.c_void_p, c.c_uint32, c.c_int, c.c_uint]
    lib.seccomp_load.argtypes = [c.c_void_p]
    allow, deny = 0x7fff0000, 0x00050000 | errno.EPERM
    rules = lib.seccomp_init(allow)
    if not rules:
        raise RuntimeError("Cannot initialize the offline renderer")
    try:
        for name in (b"socket", b"connect", b"sendto", b"sendmsg", b"sendmmsg"):
            number = lib.seccomp_syscall_resolve_name(name)
            if number < 0 or lib.seccomp_rule_add(rules, deny, number, 0) != 0:
                raise RuntimeError(f"Unable to deny {name!r}")
        if lib.seccomp_load(rules) != 0:
            raise RuntimeError("Network isolation unavailable")
    finally:
        lib.seccomp_release(rules)
    for family in (socket.AF_INET, socket.AF_INET6, socket.AF_UNIX):
        try:
            s = socket.socket(family)
        except PermissionError:
            continue
        s.close()
        raise RuntimeError("Network isolation check failed")


if __name__ == "__main__":
    block_network()
    print("Network disabled. IPv4, IPv6 and local socket creation all denied.")
