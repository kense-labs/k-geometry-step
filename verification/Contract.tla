---- MODULE Contract ----
\* sync: e3b228d96da0b9eaf40dfa14e329ceb1482f24af
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e3b228d
\* anchor accepted: verification/model.k:5@e3b228d
\* anchor post: verification/model.k:5@e3b228d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,9,10,11,15}
Observed == {1,2,3,9,10,11,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e3b228d
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
