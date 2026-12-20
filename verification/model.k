import std;
import db_timescale from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var ht = db_timescale::HyperTable { .. };
    db_timescale::insert_row(ht, 0, 2);
    db_timescale::insert_row(ht, 2, 3);
    db_timescale::insert_row(ht, 4, 5);
    db_timescale::insert_row(ht, 7, 7);
    var idx: i64 = 0;
    for w in 0..4 {
        for tb in 0..7 {
            let exp = w > 0 && (tb % w) == 0;
            var wr: i64 = 0;
            var ws: i64 = 0;
            if exp {
                if (0 / w) * w == tb { wr += 1; ws += 2; }
                if (2 / w) * w == tb { wr += 1; ws += 3; }
                if (4 / w) * w == tb { wr += 1; ws += 5; }
                if (7 / w) * w == tb { wr += 1; ws += 7; }
            }
            let r = db_timescale::bucket_query(ht, 3, w, tb);
            let post = if exp { r.rc == 0 && r.rows == wr && r.bucket_sum == ws } else { r.rc > 0 && r.rows == 0 && r.req_id == 3 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
