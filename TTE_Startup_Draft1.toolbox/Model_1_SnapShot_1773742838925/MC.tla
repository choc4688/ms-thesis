---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1777694018593226000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1777694018593227000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1777694018593228000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1777694018593229000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1777694018593230000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1777694018593231000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1777694018593232000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1777694018593233000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1777694018593234000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1777694018593235000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1777694018593236000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1777694018593237000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1777694018593238000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1777694018593239000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1777694018593240000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1777694018593241000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1777694018593242000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1777694018593243000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1777694018593244000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1777694018593245000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1777694018593246000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1777694018593247000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1777694018593248000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1777694018593249000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:36sm_sleep_timeout
const_1777694018593250000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:37sm_poweron_timeout
const_1777694018593251000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:38cm_poweron_timeout
const_1777694018593252000 == 
TRUE
----

\* SPECIFICATION definition @modelBehaviorSpec:0
spec_1777694018593253000 ==
/\ Top_Init
/\ [][Top_Next]_allVars
/\ Top_Next_Fairness
/\ <>(CM_2_state = CM_INTEGRATE)
/\ <>(SM_1_state = SM_UNSYNC)
/\ WF_SM_1_messages_out(SM_1!SM_Trans_INTEGRATE_3)
/\ WF_CM_2_messages_out(CM_2!CM_Trans_UNSYNC_1)
/\ WF_SM_1_local_timer(SM_1!SM_Trans_UNSYNC_3)
/\ WF_SM_1_messages_out(SM_1!SM_Trans_FLOOD_5)
/\ WF_SM_1_messages_out(SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_5)
/\ WF_SM_1_messages_out(SM_1!SM_Trans_TENTATIVE_SYNC_5)
----
\* PROPERTY definition @modelCorrectnessProperties:0
prop_1777694018593254000 ==
<>(CM_2_state = CM_INTEGRATE)
----
\* PROPERTY definition @modelCorrectnessProperties:1
prop_1777694018593255000 ==
<>(SM_1_state = SM_INTEGRATE)
----
\* PROPERTY definition @modelCorrectnessProperties:2
prop_1777694018593256000 ==
<>(CM_2_state = CM_SYNC)
----
\* PROPERTY definition @modelCorrectnessProperties:3
prop_1777694018593257000 ==
<>(SM_1_state = SM_SYNC)
----
=============================================================================
\* Modification History
\* Created Fri May 01 21:53:38 MDT 2026 by chase
