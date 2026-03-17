--------------------------- MODULE SimpleProgram ---------------------------

EXTENDS Integers
VARIABLES i, pc

Init == (pc = "start") /\ (i = 0)

Pick == \/  /\ pc = "start"
            /\ i' \in 0..1000
            /\ pc' = "middle"
           
Add1 == \/  /\ pc = "middle"
            /\ i' = i + 1
            /\ pc' = "done"
            
Next == Pick \/ Add1



=============================================================================
\* Modification History
\* Last modified Sun Feb 22 00:08:43 MST 2026 by chase
\* Created Sun Feb 22 00:03:03 MST 2026 by chase
