import std;
import widgets_breadcrumb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dis in 0..2 {
        for cur in 1..5 {
            for tgt in 0..6 {
                var b = widgets_breadcrumb::BreadcrumbState { depth: cur, disabled: dis == 1, nav_count: 0 };
                let exp = dis == 0 && tgt >= 1 && tgt <= cur;
                let r = widgets_breadcrumb::navigate_path(b, tgt);
                let post = if exp {
                    r.rc == 0 && b.depth == tgt && r.popped == cur - tgt && b.nav_count == (if tgt < cur { 1 } else { 0 })
                } else {
                    r.rc > 0 && b.depth == cur && b.nav_count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
