import std;
import collections_ordered from "..";

fn main() {
    var a = collections_ordered::Map { .. }; var b = collections_ordered::Map { .. };
    assert(collections_ordered::range_entries(a, 0, 1, b) && b.n == 0);
    for i in 256 { assert(collections_ordered::put(a, 255 - i, i)); }
    assert(!collections_ordered::put(a, 300, 1) && collections_ordered::put(a, 128, 7));
    assert(collections_ordered::erase(a, 127) && !collections_ordered::erase(a, 127));
    assert(collections_ordered::range_entries(a, 126, 130, b) && b.n == 3 && b.values[1] == 7);
    assert(!collections_ordered::range_entries(a, 5, 2, b) && b.n == 3);
    print("E2E OK");
}
