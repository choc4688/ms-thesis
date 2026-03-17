---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1773729807676596000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1773729807676597000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1773729807676598000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1773729807676599000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1773729807676600000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1773729807676601000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1773729807676602000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1773729807676603000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1773729807676604000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1773729807676605000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1773729807676606000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1773729807676607000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1773729807676608000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1773729807676609000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1773729807676610000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1773729807676611000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1773729807676612000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1773729807676613000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1773729807676614000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1773729807676615000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1773729807676616000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1773729807676617000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1773729807676618000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1773729807676619000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_1773729807677620000 ==
SM_Priority_Next /\ SM_Next_State
----
=============================================================================
\* Modification History
\* Created Tue Mar 17 00:43:27 MDT 2026 by chase
