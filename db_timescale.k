namespace db_timescale;

import std;
import .internal.db_timescale_core;

struct HyperTable {
    len: i64     = 0,
    ts:  i64[16] = [0; 16],
    val: i64[16] = [0; 16],
}

struct BucketAgg {
    ok:         bool = false,
    rc:         i64  = 0,
    req_id:     i64  = 0,
    rows:       i64  = 0,
    bucket_sum: i64  = 0,
}

inline fn timescale_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid bucket width or target bucket alignment";
}

inline fn insert_row(ht: HyperTable&, ts: i64, val: i64) -> bool {
    if ht.len >= 16 || ts < 0 { return false; }
    ht.ts[(ht.len) & 15] = ts;
    ht.val[(ht.len) & 15] = val;
    ht.len += 1;
    return true;
}

inline fn bucket_query(ht: HyperTable&, req_id: i64, width: i64, target_bucket: i64) -> BucketAgg {
    if req_id <= 0 || width <= 0 || target_bucket < 0 || (target_bucket % width) != 0 {
        return BucketAgg { ok: false, rc: 1, req_id: req_id, rows: 0, bucket_sum: 0 };
    }
    var rows: i64 = 0;
    var sum:  i64 = 0;
    for i in 0..ht.len {
        if db_timescale_core::bucket_start(ht.ts[i], width) == target_bucket {
            rows += 1;
            sum += ht.val[(i) & 15];
        }
    }
    return BucketAgg { ok: true, rc: 0, req_id: req_id, rows: rows, bucket_sum: sum };
}
