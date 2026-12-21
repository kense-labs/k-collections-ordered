import std;
import collections_ordered from "..";

fn main() {
    var a = collections_ordered::Map { .. }; var b = collections_ordered::Map { .. };
    var v: i64 = 0;
    assert(collections_ordered::is_empty(a) && !collections_ordered::min_key(a, v) && !collections_ordered::max_key(a, v));
    assert(collections_ordered::range_entries(a, 0, 1, b) && b.n == 0);
    for i in 256 { assert(collections_ordered::put(a, 255 - i, i)); }
    assert(!collections_ordered::is_empty(a) && collections_ordered::min_key(a, v) && v == 0);
    assert(collections_ordered::max_key(a, v) && v == 255);
    assert(!collections_ordered::put(a, 300, 1) && collections_ordered::put(a, 128, 7));
    assert(collections_ordered::contains(a, 128) && collections_ordered::get(a, 128, v) && v == 7);
    assert(!collections_ordered::contains(a, 999) && !collections_ordered::get(a, 999, v));
    assert(collections_ordered::erase(a, 127) && !collections_ordered::erase(a, 127));
    assert(collections_ordered::range_entries(a, 126, 130, b) && b.n == 3 && b.values[1] == 7);
    assert(!collections_ordered::range_entries(a, 5, 2, b) && b.n == 3);
    collections_ordered::clear(b);
    assert(collections_ordered::is_empty(b));
    print("E2E OK");
}
