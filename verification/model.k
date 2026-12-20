import std;
import build_compiledb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for di in 0..3 {
        for fi in 0..3 {
            for ci in 0..3 {
                let d = if di == 0 { "/work" } else if di == 1 { "work" } else { "" };
                let f = if fi == 0 { "main.k" } else if fi == 1 { "" } else { "a\"b" };
                let c = if ci == 0 { "k build" } else if ci == 1 { "" } else { "bad\\cmd" };
                let exp = di == 0 && fi == 0 && ci == 0;
                let r = build_compiledb::write_commands(d, f, c);
                let post = if exp {
                    r.rc == 0 && starts_with(r.json[..], "{\"directory\":\"/work\"") && ends_with(r.json[..], "\"}")
                } else {
                    r.rc > 0 && r.json.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
