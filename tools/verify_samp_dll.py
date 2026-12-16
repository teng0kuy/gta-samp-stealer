#!/usr/bin/env python3
"""Static check: does a samp.dll match one of the versions supported by the stealer?

Usage: python3 tools/verify_samp_dll.py /path/to/samp.dll
"""
import struct
import sys

VERSIONS = [
    # name, close_rva, chat_rva, get_player_pool_rva, get_local_name_rva
    ("0.3.7-R1", 0x6C040, 0x57F0, 0x1160, 0x13CD0),
    ("0.3.7-R2", 0x6C0F0, 0x57E0, 0x1170, 0x9FF0),
    ("0.3.7-R3", 0x6FF40, 0x5820, 0x1160, 0xA170),
    ("0.3.7-R4", 0x70660, 0x5A00, 0x1170, 0xA4D0),
    ("0.3.7-R5", 0x70630, 0x5A10, 0x1170, 0xA4E0),
    ("0.3.DL-R1", 0x700D0, 0x5860, 0x1170, 0xA1D0),
]


def rva2off(data, rva):
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    n = struct.unpack_from("<H", data, pe + 6)[0]
    opt = struct.unpack_from("<H", data, pe + 20)[0]
    sec = pe + 24 + opt
    for i in range(n):
        vsize, vaddr, rsize, rptr = struct.unpack_from("<IIII", data, sec + i * 40 + 8)
        if vaddr <= rva < vaddr + max(vsize, rsize):
            off = rptr + (rva - vaddr)
            if off < len(data):
                return off
    return None


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    data = open(sys.argv[1], "rb").read()
    prologue = bytes.fromhex("558bec83e4f86aff68")
    fs_mov = bytes.fromhex("64a100000000")
    matches = []
    for name, close_rva, chat_rva, pool_rva, name_rva in VERSIONS:
        off = rva2off(data, close_rva)
        if off is None:
            continue
        if data[off:off + 9] != prologue:
            continue
        if data[off + 0x0D:off + 0x13] != fs_mov:
            continue
        o_chat = rva2off(data, chat_rva)
        o_pool = rva2off(data, pool_rva)
        o_name = rva2off(data, name_rva)
        ok_chat = o_chat is not None and data[o_chat:o_chat + 6] == fs_mov
        ok_pool = o_pool is not None and data[o_pool:o_pool + 2] == bytes.fromhex("8b81")
        ok_name = o_name is not None and data[o_name] in (0x83, 0x56, 0x8B)
        matches.append((name, ok_chat, ok_pool, ok_name))
    for name, a, b, c in matches:
        print("%s: close=OK chat=%s pool=%s name=%s" %
              (name, "OK" if a else "?", "OK" if b else "?", "OK" if c else "?"))
    if not matches:
        print("no known version matched")
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
