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
    print("E2E OK");
}
