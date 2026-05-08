---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1778260823736263000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1778260823736264000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1778260823736265000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1778260823736266000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1778260823736267000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1778260823736268000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1778260823736269000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1778260823736270000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1778260823736271000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1778260823736272000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1778260823736273000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1778260823736274000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1778260823736275000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1778260823736276000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1778260823736277000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1778260823736278000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1778260823736279000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1778260823736280000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1778260823736281000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1778260823736282000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1778260823736283000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1778260823736284000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1778260823736285000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1778260823736286000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:36sm_sleep_timeout
const_1778260823736287000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:37sm_poweron_timeout
const_1778260823736288000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:38cm_poweron_timeout
const_1778260823736289000 == 
TRUE
----

\* INVARIANT definition @modelCorrectnessInvariants:0
inv_1778260823736290000 ==
~(SM_1_state = SM_SYNC)
----
\* PROPERTY definition @modelCorrectnessProperties:0
prop_1778260823736291000 ==
<>(CM_1_state = CM_SYNC)
----
=============================================================================
\* Modification History
\* Created Fri May 08 11:20:23 MDT 2026 by chase
