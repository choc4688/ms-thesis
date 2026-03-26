---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_17745234077222081000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_17745234077222082000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_17745234077222083000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_17745234077222084000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_17745234077222085000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_17745234077222086000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_17745234077222087000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_17745234077222088000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_17745234077222089000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_17745234077222090000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_17745234077222091000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_17745234077222092000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_17745234077222093000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_17745234077222094000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_17745234077222095000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_17745234077222096000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_17745234077222097000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_17745234077222098000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_17745234077222099000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_17745234077222100000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_17745234077222101000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_17745234077222102000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_17745234077222103000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_17745234077222104000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:36sm_sleep_timeout
const_17745234077222105000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:37sm_poweron_timeout
const_17745234077222106000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:38cm_poweron_timeout
const_17745234077222107000 == 
TRUE
----

\* INIT definition @modelBehaviorInit:0
init_17745234077222108000 ==
/\ Top_Init
----
\* NEXT definition @modelBehaviorNext:0
next_17745234077222109000 ==
/\ Top_Next
----
=============================================================================
\* Modification History
\* Created Thu Mar 26 05:10:07 MDT 2026 by chase
