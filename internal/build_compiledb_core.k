namespace build_compiledb_core;

import std;

inline fn has_json_unsafe(s: const u8[:]) -> bool {
    for i in 0..s.len {
        if s[i] == 34 || s[i] == 92 || s[i] == 10 { return true; }
    }
    return false;
}
