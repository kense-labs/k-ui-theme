import std;
import ui_theme from "..";

fn main() {
    let r = ui_theme::resolve_theme(0, true, 0);
    assert(r.ok && r.value == 18 && r.source == 2);

    let e = ui_theme::resolve_theme(9, false, 0);
    assert(!e.ok && e.rc == 1);
    assert(ui_theme::theme_diagnostic(e.rc) == "unknown_theme_token");

    let ov = ui_theme::resolve_theme(0, true, 128);
    assert(ov.ok && ov.value == 128 && ov.source == 1);
    assert(ui_theme::theme_diagnostic(0) == "ok");
    assert(ui_theme::theme_diagnostic(1) == "unknown_theme_token");
    assert(ui_theme::theme_diagnostic(2) == "negative_override_value");
    assert(ui_theme::theme_diagnostic(99) == "unknown_error");
    let cov_r_1 = ui_theme::resolve_theme(0, true, -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
