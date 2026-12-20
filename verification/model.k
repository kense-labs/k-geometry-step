import std;
import geometry_step from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "ISO-10303-21;DATA;#1=A();END-ISO-10303-21;",
        "ISO-10303-21;HEADER;ENDSEC;DATA;#1=A();#2=B();ENDSEC;END-ISO-10303-21;",
        "ISO-10303-21;DATA;#10=CARTESIAN_POINT();#20=DIRECTION();#30=VECTOR();END-ISO-10303-21;",
        "ISO-10303-21;DATA;#1=A();",
        "DATA;#1=A();END-ISO-10303-21;",
        "ISO-10303-21;HEADER;END-ISO-10303-21;",
        "ISO-10303-21;DATA;END-ISO-10303-21;",
        "ISO-10303-21;DATA;#abc=X();END-ISO-10303-21;",
        "ISO-10303-21;DATA;#9=SOL();END-ISO-10303-21;",
        "ISO-10303-21;DATA;#1=P();#2=Q();END-ISO-10303-21;",
        "ISO-10303-21;DATA;#1=P();#2=Q();#3=R();#4=S();END-ISO-10303-21;",
        "",
        "ISO-10303-21;",
        "END-ISO-10303-21;",
        "ISO-10303-21;DATA;#77=FACE();END-ISO-10303-21;",
        "ISO-10303-21;DATA;#77=FACE();ENDSEC;",
    ];
    let exps: const bool[16] = [
        true, true, true,
        false, false, false, false, false,
        true, true, true,
        false, false, false,
        true, false,
    ];
    for i in 0..16 {
        let r = geometry_step::import_model(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.entity_count >= 1 } else { r.rc > 0 && r.entity_count == 0 };
        law(i, exps[i], r.ok, post);
    }
}
