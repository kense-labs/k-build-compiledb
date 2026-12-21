namespace build_compiledb;

import std;
import .internal.build_compiledb_core;

struct CompileEntry {
    ok:   bool      = false,
    rc:   i64       = 0,
    json: u8[..255] = "",
}

inline fn compiledb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "directory_must_be_absolute"; }
    if rc == 2 { return "empty_or_unsafe_field"; }
    return "unknown_error";
}

inline fn write_commands(dir: const u8[:], file: const u8[:], cmd: const u8[:]) -> CompileEntry {
    if dir.len == 0 || dir[0] != 47 {
        return CompileEntry { ok: false, rc: 1, .. };
    }
    if file.len == 0 || cmd.len == 0 || build_compiledb_core::has_json_unsafe(dir) || build_compiledb_core::has_json_unsafe(file) || build_compiledb_core::has_json_unsafe(cmd) {
        return CompileEntry { ok: false, rc: 2, .. };
    }
    var buf: u8[>..] = [];
    buf.append("{\"directory\":\"");
    buf.append(dir);
    buf.append("\",\"file\":\"");
    buf.append(file);
    buf.append("\",\"command\":\"");
    buf.append(cmd);
    buf.append("\"}");
    var out = CompileEntry { ok: true, rc: 0, .. };
    out.json = buf[..];
    return out;
}
