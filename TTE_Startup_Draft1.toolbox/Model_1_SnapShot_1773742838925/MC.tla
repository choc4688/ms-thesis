---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_17745077659231065000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_17745077659231066000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_17745077659231067000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_17745077659231068000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_17745077659231069000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_17745077659231070000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_17745077659231071000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_17745077659231072000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_17745077659231073000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_17745077659231074000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_17745077659231075000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_17745077659231076000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_17745077659231077000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_17745077659231078000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_17745077659231079000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_17745077659231080000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_17745077659231081000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_17745077659231082000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_17745077659231083000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_17745077659231084000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_17745077659231085000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_17745077659231086000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_17745077659231087000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_17745077659231088000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:41cm_my_priority
const_17745077659231089000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:42cm_master_id
const_17745077659231090000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:43SM_default_priority
const_17745077659231091000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:44sm_master_id
const_17745077659231092000 == 
0
----

\* INIT definition @modelBehaviorInit:0
init_17745077659231093000 ==
/\ Top_Init
----
\* NEXT definition @modelBehaviorNext:0
next_17745077659231094000 ==
/\ Top_Next
/\ SM_Next_State
/\ SM_Priority_Next 
/\ CM_Next_State
----
=============================================================================
\* Modification History
\* Created Thu Mar 26 00:49:25 MDT 2026 by chase
