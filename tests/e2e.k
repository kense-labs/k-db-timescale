import std;
import db_timescale from "..";

fn main() {
    var ht = db_timescale::HyperTable { .. };
    assert(db_timescale::insert_row(ht, 1, 10));
    assert(db_timescale::insert_row(ht, 4, 20));
    assert(db_timescale::insert_row(ht, 6, 30));

    let r = db_timescale::bucket_query(ht, 1, 5, 0);
    assert(r.ok && r.rows == 2 && r.bucket_sum == 30);
    let r2 = db_timescale::bucket_query(ht, 3, 4, 4);
    assert(r2.ok && r2.rows == 2 && r2.bucket_sum == 50);

    let bad = db_timescale::bucket_query(ht, 2, 5, 3);
    assert(!bad.ok && bad.rc == 1 && bad.req_id == 2);
    assert(db_timescale::timescale_diagnostic(bad.rc) == "invalid bucket width or target bucket alignment");
    print("E2E OK");
}
