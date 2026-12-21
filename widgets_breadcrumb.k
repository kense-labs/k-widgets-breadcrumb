namespace widgets_breadcrumb;

import std;
import .internal.widgets_breadcrumb_core;

struct BreadcrumbState {
    depth:     i64  = 4,
    disabled:  bool = false,
    nav_count: i64  = 0,
}

struct NavResult {
    ok:        bool = false,
    rc:        i64  = 0,
    new_depth: i64  = 0,
    popped:    i64  = 0,
}

inline fn breadcrumb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "breadcrumb_disabled"; }
    if rc == 2 { return "invalid_target_depth"; }
    return "unknown_error";
}

inline fn navigate_path(state: BreadcrumbState&, target_depth: i64) -> NavResult {
    if state.disabled {
        return NavResult { ok: false, rc: 1, new_depth: state.depth, popped: 0 };
    }
    if state.depth <= 0 || target_depth < 1 || target_depth > state.depth {
        return NavResult { ok: false, rc: 2, new_depth: state.depth, popped: 0 };
    }
    if target_depth == state.depth {
        return NavResult { ok: true, rc: 0, new_depth: state.depth, popped: 0 };
    }
    let popped = widgets_breadcrumb_core::steps_up(state.depth, target_depth);
    state.depth = target_depth;
    state.nav_count += 1;
    return NavResult { ok: true, rc: 0, new_depth: target_depth, popped: popped };
}
