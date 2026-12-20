namespace db_timescale_core;

import std;

fn bucket_start(ts: i64, width: i64) -> i64 {
    return (ts / width) * width;
}
