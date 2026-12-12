import std;
import collections_ordered from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var a = collections_ordered::Map { .. }; var b = collections_ordered::Map { .. };
        for k in 4 { collections_ordered::put(a, 3 - k, k); }
        collections_ordered::put(b, 9, 10);
        let l = i / 8 - 2; let h = i % 8 - 2; let ok = collections_ordered::range_entries(a, l, h, b);
        var valid = a.n == 4;
        var n = 0;
        for k in 4 { if l <= k && k < h { valid = valid && b.keys[n] == k && b.values[n] == 3 - k; n += 1; } }
        law(i, h >= l, ok, valid && (if ok { b.n == n } else { b.n == 1 && b.keys[0] == 9 })); }
}
