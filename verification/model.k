import std;
import desktop_screen from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for perm in 0..2 {
        for x_i in 0..3 {
            for w_i in 0..4 {
                let x = if x_i == 0 { -5 } else if x_i == 1 { 0 } else { 80 };
                let w = if w_i == 0 { 0 } else if w_i == 1 { 10 } else if w_i == 2 { 20 } else { 40 };
                let exp = perm == 1 && x >= 0 && w > 0 && x + w <= 100;
                let r = desktop_screen::capture_region(perm == 1, x, 10, w, 20, 100, 100);
                let post = if exp {
                    r.rc == 0 && r.rgba_bytes == w * 20 * 4
                } else {
                    r.rc > 0 && r.rgba_bytes == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
