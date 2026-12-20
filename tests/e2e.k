import std;
import widgets_breadcrumb from "..";

fn main() {
    var b = widgets_breadcrumb::BreadcrumbState { depth: 5, disabled: false, nav_count: 0 };
    let r = widgets_breadcrumb::navigate_path(b, 2);
    assert(r.ok && r.new_depth == 2 && r.popped == 3 && b.nav_count == 1);

    let bad = widgets_breadcrumb::navigate_path(b, 4);
    assert(!bad.ok && bad.rc == 2 && b.depth == 2);
    assert(widgets_breadcrumb::breadcrumb_diagnostic(bad.rc) == "invalid_target_depth");

    let same = widgets_breadcrumb::navigate_path(b, 2);
    assert(same.ok && same.popped == 0 && b.nav_count == 1);
    print("E2E OK");
}
