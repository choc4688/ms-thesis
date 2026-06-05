---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* INIT definition @modelBehaviorInit:0
init_17738994185892000 ==
SM_Init
----
\* NEXT definition @modelBehaviorNext:0
next_17738994185893000 ==
SM_Priority_Next /\ SM_Next_State
----
\* PROPERTY definition @modelCorrectnessProperties:0
prop_17738994185894000 ==
<>(SM_state=SM_UNSYNC)
----
=============================================================================
\* Modification History
\* Created Wed Mar 18 23:50:18 MDT 2026 by chase
