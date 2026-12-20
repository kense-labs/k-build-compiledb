import std;
import build_compiledb from "..";

fn main() {
    let r = build_compiledb::write_commands("/src", "a.k", "k build");
    assert(r.ok && r.json[..] == "{\"directory\":\"/src\",\"file\":\"a.k\",\"command\":\"k build\"}");

    let rel = build_compiledb::write_commands("src", "a.k", "k build");
    assert(!rel.ok && rel.rc == 1);
    assert(build_compiledb::compiledb_diagnostic(rel.rc) == "directory_must_be_absolute");
    assert(build_compiledb::compiledb_diagnostic(2) == "empty_or_unsafe_field");
    assert(build_compiledb::compiledb_diagnostic(99) == "unknown_error");
    let e2 = build_compiledb::write_commands("/src", "", "k build");
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
