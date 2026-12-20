import std;
import geometry_step from "..";

fn main() {
    let doc = "ISO-10303-21;HEADER;ENDSEC;DATA;#1=CARTESIAN_POINT('',(0.,0.,0.));#2=VERTEX_POINT('',#1);ENDSEC;END-ISO-10303-21;";
    let r = geometry_step::import_model(doc);
    assert(r.ok && r.entity_count == 2);

    let bad = geometry_step::import_model("ISO-10303-21;DATA;#1=POINT();");
    assert(!bad.ok && bad.rc == 3);
    assert(geometry_step::step_diagnostic(bad.rc) == "missing_step_terminator");
    print("E2E OK");
}
