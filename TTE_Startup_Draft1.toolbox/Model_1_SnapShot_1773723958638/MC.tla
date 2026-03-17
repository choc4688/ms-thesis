---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1773723955577367000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1773723955577368000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1773723955577369000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1773723955577370000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1773723955577371000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1773723955577372000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1773723955577373000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1773723955577374000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1773723955577375000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1773723955577376000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1773723955577377000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1773723955577378000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1773723955577379000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1773723955577380000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1773723955577381000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1773723955577382000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1773723955577383000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1773723955577384000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1773723955577385000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1773723955577386000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1773723955577387000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1773723955577388000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1773723955577389000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1773723955577390000 == 
8
----

\* NEXT definition @modelBehaviorNext:0
next_1773723955577391000 ==
SM_Priority_Next /\ SM_Next_State
----
=============================================================================
\* Modification History
\* Created Mon Mar 16 23:05:55 MDT 2026 by chase
