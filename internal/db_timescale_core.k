namespace db_timescale_core;

import std;

inline fn bucket_start(ts: i64, width: i64) -> i64 {
    if (width & (width - 1)) == 0 {
        return ts & ~(width - 1);
    }
    let uq = (ts as! u64) / (width as! u64);
    return (uq * (width as! u64)) as! i64;
}
