import std;
import build_compiledb from "..";

fn main() {
    let r = build_compiledb::write_commands("/src", "a.k", "k build");
    assert(r.ok && r.json[..] == "{\"directory\":\"/src\",\"file\":\"a.k\",\"command\":\"k build\"}");

    let rel = build_compiledb::write_commands("src", "a.k", "k build");
    assert(!rel.ok && rel.rc == 1);
    assert(build_compiledb::compiledb_diagnostic(rel.rc) == "directory_must_be_absolute");
    print("E2E OK");
}
