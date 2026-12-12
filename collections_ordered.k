namespace collections_ordered;

import std;

struct Map { keys: i64[256] = [0; 256], values: i64[256] = [0; 256], n: i64 = 0 }
fn lower(m: Map&, key: i64) -> i64 {
    var l = 0; var r = m.n;
    while l < r { let mid = (l + r) / 2; if m.keys[mid] < key { l = mid + 1; } else { r = mid; } }
    return l;
}
fn put(m: Map&, key: i64, v: i64) -> bool {
    let j = lower(m, key);
    if j < m.n && m.keys[j] == key { m.values[j] = v; return true; }
    if m.n == 256 { return false; }
    var i = m.n;
    while i > j { m.keys[i] = m.keys[i - 1]; m.values[i] = m.values[i - 1]; i -= 1; }
    m.keys[j] = key; m.values[j] = v; m.n += 1; return true;
}
fn erase(m: Map&, key: i64) -> bool {
    let j = lower(m, key); if j == m.n || m.keys[j] != key { return false; }
    m.n -= 1;
    for i in j..m.n { m.keys[i] = m.keys[i + 1]; m.values[i] = m.values[i + 1]; }
    return true;
}
fn range_entries(m: Map&, lo: i64, hi: i64, out: Map&) -> bool {
    if lo > hi { return false; }
    var tmp = Map { .. };
    for i in lower(m, lo)..lower(m, hi) { put(tmp, m.keys[i], m.values[i]); }
    out = tmp; return true;
}
fn ordered_diagnostic(lo: i64, hi: i64) -> const u8[:] { if hi < lo { return "reversed interval"; } return ""; }
