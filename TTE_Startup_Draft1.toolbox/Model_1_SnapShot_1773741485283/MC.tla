---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_17737414812151027000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_17737414812151028000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_17737414812151029000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_17737414812151030000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_17737414812151031000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_17737414812151032000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_17737414812151033000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_17737414812151034000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_17737414812151035000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_17737414812151036000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_17737414812151037000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_17737414812151038000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_17737414812151039000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_17737414812151040000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_17737414812151041000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_17737414812151042000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_17737414812151043000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_17737414812151044000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_17737414812151045000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_17737414812151046000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_17737414812151047000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_17737414812151048000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_17737414812151049000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_17737414812151050000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_17737414812151051000 ==
SM_Priority_Next /\ SM_Next_State
----
\* PROPERTY definition @modelCorrectnessProperties:0
prop_17737414812151052000 ==
<>[](SM_state=SM_UNSYNC)
----
=============================================================================
\* Modification History
\* Created Tue Mar 17 03:58:01 MDT 2026 by chase
