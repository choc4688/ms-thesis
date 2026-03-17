---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1773724052642443000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1773724052642444000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1773724052642445000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1773724052642446000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1773724052642447000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1773724052642448000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1773724052642449000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1773724052642450000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1773724052642451000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1773724052642452000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1773724052642453000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1773724052642454000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1773724052642455000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1773724052642456000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1773724052642457000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1773724052642458000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1773724052642459000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1773724052642460000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1773724052642461000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1773724052642462000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1773724052642463000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1773724052642464000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1773724052642465000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1773724052642466000 == 
8
----

\* INIT definition @modelBehaviorInit:0
init_1773724052642467000 ==
SM_Priority_Init /\ SM_Init
----
\* NEXT definition @modelBehaviorNext:0
next_1773724052642468000 ==
SM_Priority_Next /\ SM_Next_State
----
=============================================================================
\* Modification History
\* Created Mon Mar 16 23:07:32 MDT 2026 by chase
