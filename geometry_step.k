namespace geometry_step;

import std;
import .internal.core;

struct StepModel {
    ok:           bool = false,
    rc:           i64  = 0,
    entity_count: i64  = 0,
}

fn step_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_iso_10303_21_header"; }
    if rc == 2 { return "missing_data_section"; }
    if rc == 3 { return "missing_step_terminator"; }
    return "no_step_entities_found";
}

fn import_model(doc: const u8[:]) -> StepModel {
    if core::find_tok(doc, 0, "ISO-10303-21;") != 0 {
        return StepModel { ok: false, rc: 1, .. };
    }
    let data_pos = core::find_tok(doc, 0, "DATA;");
    if data_pos < 0 {
        return StepModel { ok: false, rc: 2, .. };
    }
    if core::find_tok(doc, 0, "END-ISO-10303-21;") < 0 {
        return StepModel { ok: false, rc: 3, .. };
    }
    let cnt = core::count_step_entities(doc, data_pos);
    if cnt == 0 {
        return StepModel { ok: false, rc: 4, .. };
    }
    return StepModel { ok: true, rc: 0, entity_count: cnt };
}
