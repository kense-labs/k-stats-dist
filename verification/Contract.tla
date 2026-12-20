---- MODULE Contract ----
\* sync: 906e5df69f19313bf1eaf4a60679e378e7434608
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@906e5df
\* anchor accepted: verification/model.k:6@906e5df
\* anchor post: verification/model.k:6@906e5df
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,10,11,12,16,17,18}
Observed == {4,5,6,10,11,12,16,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@906e5df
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
