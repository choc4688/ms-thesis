---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1773724206004546000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1773724206004547000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1773724206004548000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1773724206004549000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1773724206004550000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1773724206004551000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1773724206004552000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1773724206004553000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1773724206004554000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1773724206004555000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1773724206004556000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1773724206004557000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1773724206004558000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1773724206004559000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1773724206004560000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1773724206004561000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1773724206004562000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1773724206004563000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1773724206004564000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1773724206004565000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1773724206004566000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1773724206004567000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1773724206004568000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1773724206004569000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_1773724206004570000 ==
SM_Priority_Next /\ SM_Next_State
----
=============================================================================
\* Modification History
\* Created Mon Mar 16 23:10:06 MDT 2026 by chase
