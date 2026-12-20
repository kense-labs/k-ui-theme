import std;
import ui_theme from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for slot in 0..4 {
        for d in 0..2 {
            for ov_i in 0..3 {
                let dark = d == 1;
                let ov = if ov_i == 0 { -1 } else if ov_i == 1 { 0 } else { 77 };
                let exp = ov >= 0 && slot >= 0 && slot <= 2;
                let r = ui_theme::resolve_theme(slot, dark, ov);
                let post = if exp {
                    if ov > 0 {
                        r.value == ov && r.source == 1
                    } else {
                        r.value > 0 && r.source == (if dark { 2 } else { 3 })
                    }
                } else {
                    r.rc > 0 && r.source == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
