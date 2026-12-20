import std;
import geometry_step from "..";

fn main() {
    let doc = "ISO-10303-21;HEADER;ENDSEC;DATA;#1=CARTESIAN_POINT('',(0.,0.,0.));#2=VERTEX_POINT('',#1);ENDSEC;END-ISO-10303-21;";
    let r = geometry_step::import_model(doc);
    assert(r.ok && r.entity_count == 2);

    let bad = geometry_step::import_model("ISO-10303-21;DATA;#1=POINT();");
    assert(!bad.ok && bad.rc == 3);
    assert(geometry_step::step_diagnostic(bad.rc) == "missing_step_terminator");

    let b1 = geometry_step::import_model("DATA;END-ISO-10303-21;");
    assert(!b1.ok && b1.rc == 1);
    let b2 = geometry_step::import_model("ISO-10303-21;END-ISO-10303-21;");
    assert(!b2.ok && b2.rc == 2);
    let b4 = geometry_step::import_model("ISO-10303-21;DATA;ENDSEC;END-ISO-10303-21;");
    assert(!b4.ok && b4.rc == 4);
    assert(geometry_step::step_diagnostic(0) == "ok");
    assert(geometry_step::step_diagnostic(1) == "missing_iso_10303_21_header");
    assert(geometry_step::step_diagnostic(2) == "missing_data_section");
    assert(geometry_step::step_diagnostic(4) == "no_step_entities_found");
    print("E2E OK");
}
