---- MODULE Contract ----
\* sync: d6c84934f51265b14ed4ed2bf2c9c3ac07adcce6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@d6c8493
\* anchor accepted: verification/model.k:6@d6c8493
\* anchor post: verification/model.k:6@d6c8493
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@d6c8493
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
