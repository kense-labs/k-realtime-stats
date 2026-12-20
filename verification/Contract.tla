---- MODULE Contract ----
\* sync: e954a9bcda6b0ae3717f1ee29dbf57303af7d507
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e954a9b
\* anchor accepted: verification/model.k:5@e954a9b
\* anchor post: verification/model.k:5@e954a9b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,9,11,12,13,14}
Observed == {6,7,8,9,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e954a9b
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
