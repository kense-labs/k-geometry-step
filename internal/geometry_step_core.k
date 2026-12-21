namespace geometry_step_core;

import std;

inline fn find_tok(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            let k = i + j; if k < 0 || k >= hay.len || hay[k] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

inline fn count_step_entities(doc: const u8[:], start: i64) -> i64 {
    var cnt: i64 = 0;
    var i = start;
    while i >= 0 && i < doc.len {
        if doc[i] == 35 { // '#'
            var j = i + 1;
            var digits: i64 = 0;
            while j < doc.len && doc[j] >= 48 && doc[j] <= 57 { digits += 1; j += 1; }
            if digits > 0 && j < doc.len && doc[j] == 61 { cnt += 1; }
            i = j;
        } else {
            i += 1;
        }
    }
    return cnt;
}
