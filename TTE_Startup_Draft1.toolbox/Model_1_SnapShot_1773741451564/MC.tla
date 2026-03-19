---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1773741450515975000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1773741450515976000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1773741450515977000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1773741450515978000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1773741450515979000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1773741450515980000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1773741450515981000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1773741450515982000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1773741450515983000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1773741450515984000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1773741450515985000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1773741450515986000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1773741450515987000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1773741450515988000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1773741450515989000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1773741450515990000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1773741450515991000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1773741450515992000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1773741450515993000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1773741450515994000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1773741450515995000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1773741450515996000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1773741450515997000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1773741450515998000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_1773741450515999000 ==
SM_Priority_Next /\ SM_Next_State
----
\* INVARIANT definition @modelCorrectnessInvariants:0
inv_17737414505151000000 ==
<>[](SM_state=SM_UNSYNC)
----
=============================================================================
\* Modification History
\* Created Tue Mar 17 03:57:30 MDT 2026 by chase
