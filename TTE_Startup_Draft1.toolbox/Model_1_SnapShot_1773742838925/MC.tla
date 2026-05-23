---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1779546065469186000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1779546065469187000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1779546065469188000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1779546065469189000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1779546065469190000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1779546065469191000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1779546065469192000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1779546065469193000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1779546065469194000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1779546065469195000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1779546065469196000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1779546065469197000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1779546065469198000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1779546065469199000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1779546065469200000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1779546065469201000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1779546065469202000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1779546065469203000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1779546065469204000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1779546065469205000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1779546065469206000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1779546065469207000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1779546065469208000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1779546065469209000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:36sm_sleep_timeout
const_1779546065469210000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:37sm_poweron_timeout
const_1779546065469211000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:38cm_poweron_timeout
const_1779546065469212000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:44cm_tentative_to_unsync_threshold_sync
const_1779546065469213000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:45cm_listen_timeout
const_1779546065469214000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:46cm_unsync_to_tentative_threshold
const_1779546065469215000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:47cm_sync_to_sync_threshold
const_1779546065469216000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:48cm_compress_int
const_1779546065469217000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:49cm_tentative_to_sync_threshold
const_1779546065469218000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:50cm_integrate_to_sync_threshold
const_1779546065469219000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:51cm_sync_to_unsync_threshold
const_1779546065469220000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:52cm_tentative_to_unsync_threshold_async
const_1779546065469221000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:53cm_integrate_to_wait_threshold
const_1779546065469222000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:54cm_unsync_to_sync_threshold
const_1779546065469223000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:55sm_unsync_to_tentative_threshold
const_1779546065469224000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:56sm_integrate_to_wait_threshold
const_1779546065469225000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:57sm_priority_timeout
const_1779546065469226000 == 
4
----

\* CONSTANT definitions @modelParameterConstants:58sm_coldstart_timeout
const_1779546065469227000 == 
20
----

\* CONSTANT definitions @modelParameterConstants:59sm_restart_timeout
const_1779546065469228000 == 
10
----

\* CONSTANT definitions @modelParameterConstants:60sm_listen_timeout
const_1779546065469229000 == 
10
----

\* PROPERTY definition @modelCorrectnessProperties:0
prop_1779546065469230000 ==
<>(CM_1_state = CM_SYNC)
----
\* PROPERTY definition @modelCorrectnessProperties:1
prop_1779546065469231000 ==
<>(SM_1_state = SM_SYNC)
----
=============================================================================
\* Modification History
\* Created Sat May 23 08:21:05 MDT 2026 by chase
