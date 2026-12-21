namespace collections_ordered;

import std;

struct Map { keys: i64[256] = [0; 256], values: i64[256] = [0; 256], n: i64 = 0 }
inline fn lower(m: Map&, key: i64) -> i64 {
    var l = 0; var r = if m.n < 0 { 0 } else if m.n > 256 { 256 } else { m.n };
    while l < r { let mid = (l + r) >> 1; if m.keys[mid & 255] < key { l = mid + 1; } else { r = mid; } }
    return l;
}
inline fn put(m: Map&, key: i64, v: i64) -> bool {
    let j = lower(m, key);
    if j < m.n && m.keys[j & 255] == key { m.values[j & 255] = v; return true; }
    if m.n == 256 { return false; }
    var i = m.n;
    while i > j { m.keys[i & 255] = m.keys[(i - 1) & 255]; m.values[i & 255] = m.values[(i - 1) & 255]; i -= 1; }
    m.keys[j & 255] = key; m.values[j & 255] = v; m.n += 1; return true;
}
inline fn get(m: Map&, key: i64, out: i64&) -> bool {
    let j = lower(m, key);
    if j < m.n && m.keys[j & 255] == key { out = m.values[j & 255]; return true; }
    return false;
}
inline fn contains(m: Map&, key: i64) -> bool {
    let j = lower(m, key);
    return j < m.n && m.keys[j & 255] == key;
}
inline fn erase(m: Map&, key: i64) -> bool {
    let j = lower(m, key); if j == m.n || m.keys[j & 255] != key { return false; }
    m.n -= 1;
    let lim = if m.n < 0 { 0 } else if m.n > 256 { 256 } else { m.n };
    for i in j..lim { m.keys[i & 255] = m.keys[(i + 1) & 255]; m.values[i & 255] = m.values[(i + 1) & 255]; }
    return true;
}
inline fn min_key(m: Map&, out: i64&) -> bool {
    if m.n <= 0 { return false; }
    out = m.keys[0];
    return true;
}
inline fn max_key(m: Map&, out: i64&) -> bool {
    if m.n <= 0 { return false; }
    out = m.keys[(m.n - 1) & 255];
    return true;
}
inline fn clear(m: Map&) { m.n = 0; }
inline fn is_empty(m: Map&) -> bool { return m.n == 0; }
inline fn range_entries(m: Map&, lo: i64, hi: i64, out: Map&) -> bool {
    if lo > hi { return false; }
    let a = lower(m, lo); let b = lower(m, hi);
    var k = 0;
    for i in a..b { out.keys[k & 255] = m.keys[i & 255]; out.values[k & 255] = m.values[i & 255]; k += 1; }
    out.n = k; return true;
}
inline fn ordered_diagnostic(lo: i64, hi: i64) -> const u8[:] { if hi < lo { return "reversed interval"; } return ""; }
