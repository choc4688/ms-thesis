---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_17737428348661235000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_17737428348661236000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_17737428348661237000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_17737428348661238000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_17737428348661239000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_17737428348661240000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_17737428348661241000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_17737428348661242000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_17737428348661243000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_17737428348661244000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_17737428348661245000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_17737428348661246000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_17737428348661247000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_17737428348661248000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_17737428348661249000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_17737428348661250000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_17737428348661251000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_17737428348661252000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_17737428348661253000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_17737428348661254000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_17737428348661255000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_17737428348661256000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_17737428348661257000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_17737428348661258000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_17737428348661259000 ==
SM_Priority_Next /\ SM_Next_State
----
\* PROPERTY definition @modelCorrectnessProperties:0
prop_17737428348661260000 ==
<>(SM_state=SM_UNSYNC)
----
=============================================================================
\* Modification History
\* Created Tue Mar 17 04:20:34 MDT 2026 by chase
