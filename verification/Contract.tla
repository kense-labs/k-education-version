---- MODULE Contract ----
\* sync: d375c2c09a22c4f5da6cd4b2365cab8d8701464a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d375c2c
\* anchor accepted: verification/model.k:5@d375c2c
\* anchor post: verification/model.k:5@d375c2c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,12,13}
Observed == {5,12,13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d375c2c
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
