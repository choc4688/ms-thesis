\* :1:__trace_var_1779546546049278000:ENABLED CM_1!CM_Trans_UNSYNC_1"$!@$!@$!@$!@$!"
\* :1:__trace_var_1779546546049280000:ENABLED CM_1!CM_Trans_UNSYNC_2"$!@$!@$!@$!@$!"
---- MODULE TE ----
EXTENDS Toolbox, TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_1779546546153284000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_1779546546153285000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_1779546546153286000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_1779546546153287000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_1779546546153288000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_1779546546153289000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_1779546546153290000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_1779546546153291000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_1779546546153292000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_1779546546153293000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_1779546546153294000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_1779546546153295000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_1779546546153296000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_1779546546153297000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_1779546546153298000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_1779546546153299000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_1779546546153300000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_1779546546153301000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_1779546546153302000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_1779546546153303000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_1779546546153304000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_1779546546153305000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_1779546546153306000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_1779546546153307000 == 
8
----

\* CONSTANT definitions @modelParameterConstants:36sm_sleep_timeout
const_1779546546153308000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:37sm_poweron_timeout
const_1779546546153309000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:38cm_poweron_timeout
const_1779546546153310000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:44cm_tentative_to_unsync_threshold_sync
const_1779546546153311000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:45cm_listen_timeout
const_1779546546153312000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:46cm_unsync_to_tentative_threshold
const_1779546546153313000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:47cm_sync_to_sync_threshold
const_1779546546153314000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:48cm_compress_int
const_1779546546153315000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:49cm_tentative_to_sync_threshold
const_1779546546153316000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:50cm_integrate_to_sync_threshold
const_1779546546153317000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:51cm_sync_to_unsync_threshold
const_1779546546153318000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:52cm_tentative_to_unsync_threshold_async
const_1779546546153319000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:53cm_integrate_to_wait_threshold
const_1779546546153320000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:54cm_unsync_to_sync_threshold
const_1779546546153321000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:55sm_unsync_to_tentative_threshold
const_1779546546153322000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:56sm_integrate_to_wait_threshold
const_1779546546153323000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:57sm_priority_timeout
const_1779546546153324000 == 
4
----

\* CONSTANT definitions @modelParameterConstants:58sm_coldstart_timeout
const_1779546546153325000 == 
20
----

\* CONSTANT definitions @modelParameterConstants:59sm_restart_timeout
const_1779546546153326000 == 
10
----

\* CONSTANT definitions @modelParameterConstants:60sm_listen_timeout
const_1779546546153327000 == 
10
----

def_ov_1779546546153328000 == 
<<
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_POWER_UP,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_POWER_UP,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_POWER_UP,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 10]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 5,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 10]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 5,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 10]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 5,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 9]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 4,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 9]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 4,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 9]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 4,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 8]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 3,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 8]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 3,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 8]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 3,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 7]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 2,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 7]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 2,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 7]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 2,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 6]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 1,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 6]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 1,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 6]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 1,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 5]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 5]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 5]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_INTEGRATE,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 4]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 4]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 4]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_INTEGRATE,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 20]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 20]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 20]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 19]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 19]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_UNSYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 19]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_FLOOD,flood_receive_1 |-> TRUE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 3]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 2]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 1]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 0,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 1,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_WAIT_4_CYCLE_START_CS,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],SM_1_local_timer |-> 0]),
([CM_1_local_sync_membership |-> <<FALSE>>,SM_1_num_stable_cycles |-> 0,SM_1_current_priority |-> 1,SM_1_to_CM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_to_SM_1_Link_out |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_async_membership |-> <<FALSE>>,CM_1_to_SM_1_Link_in |-> [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>],CM_1_local_clock |-> 0,SM_1_local_sync_membership |-> <<FALSE>>,SM_1_priority_timer |-> 4,SM_1_coldstart_priority |-> 1,CM_1_local_integration_cycle |-> 0,SM_1_local_integration_cycle |-> 0,CM_1_local_timer |-> 0,CM_1_state |-> CM_UNSYNC,dev_to_progress |-> 2,SM_1_num_unstable_cycles |-> 0,SM_1_local_async_membership |-> <<FALSE>>,SM_1_local_clock |-> 0,SM_1_coldstart_ack_priority |-> 1,SM_1_integration_priority |-> 1,SM_1_state |-> SM_TENTATIVE_SYNC,flood_receive_1 |-> FALSE,SM_1_to_CM_1_Link_out |-> [priority |-> 1, msg_type |-> integration, integration_cycle |-> 0, membership_new |-> <<TRUE>>],SM_1_local_timer |-> 0])
>>
----


\* TRACE EXPLORER variable declaration @traceExploreExpressions
VARIABLES __trace_var_1779546546049278000,__trace_var_1779546546049280000
----

\* TRACE EXPLORER identifier definition @traceExploreExpressions:0
trace_def_1779546546049277000 ==
ENABLED CM_1!CM_Trans_UNSYNC_1
----

\* TRACE EXPLORER identifier definition @traceExploreExpressions:1
trace_def_1779546546049279000 ==
ENABLED CM_1!CM_Trans_UNSYNC_2
----

\* TRACE Sub-Action definition 0
next_sa_0 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_POWER_UP
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_POWER_UP
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_POWER_UP
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                10
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 1
next_sa_1 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_POWER_UP
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                10
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                5
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                10
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 2
next_sa_2 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                5
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                10
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                5
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                10
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 3
next_sa_3 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                5
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                10
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                5
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                9
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 4
next_sa_4 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                5
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                9
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                4
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                9
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 5
next_sa_5 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                4
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                9
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                4
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                9
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 6
next_sa_6 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                4
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                9
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                4
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                8
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 7
next_sa_7 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                4
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                8
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                3
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                8
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 8
next_sa_8 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                3
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                8
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                3
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                8
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 9
next_sa_9 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                3
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                8
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                3
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                7
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 10
next_sa_10 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                3
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                7
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                2
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                7
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 11
next_sa_11 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                2
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                7
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                2
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                7
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 12
next_sa_12 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                2
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                7
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                2
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                6
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 13
next_sa_13 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                2
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                6
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                1
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                6
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 14
next_sa_14 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                1
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                6
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                1
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                6
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 15
next_sa_15 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                1
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                6
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                1
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                5
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 16
next_sa_16 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                1
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                5
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                5
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 17
next_sa_17 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                5
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                5
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 18
next_sa_18 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                5
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_INTEGRATE
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                4
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 19
next_sa_19 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_INTEGRATE
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                4
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                4
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 20
next_sa_20 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                4
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                4
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 21
next_sa_21 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                4
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 22
next_sa_22 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 23
next_sa_23 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 24
next_sa_24 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 25
next_sa_25 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 26
next_sa_26 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 27
next_sa_27 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 28
next_sa_28 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 29
next_sa_29 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 30
next_sa_30 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 31
next_sa_31 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 32
next_sa_32 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_INTEGRATE
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 33
next_sa_33 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_INTEGRATE
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                20
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 34
next_sa_34 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                20
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                20
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 35
next_sa_35 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                20
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                20
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 36
next_sa_36 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                20
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                19
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 37
next_sa_37 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                19
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                19
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 38
next_sa_38 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                19
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_UNSYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                19
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 39
next_sa_39 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_UNSYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                19
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 40
next_sa_40 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 41
next_sa_41 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 42
next_sa_42 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 43
next_sa_43 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 44
next_sa_44 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 45
next_sa_45 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 46
next_sa_46 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 47
next_sa_47 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_FLOOD
            )
        /\ flood_receive_1' = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 48
next_sa_48 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_FLOOD
            )
        /\ flood_receive_1 = (
                TRUE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 49
next_sa_49 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 50
next_sa_50 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 1, msg_type |-> coldstart_ack, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                3
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 51
next_sa_51 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                3
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 52
next_sa_52 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 53
next_sa_53 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                2
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 54
next_sa_54 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                2
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 55
next_sa_55 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 56
next_sa_56 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                1
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 57
next_sa_57 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                1
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 58
next_sa_58 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                0
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 59
next_sa_59 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                0
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                1
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 60
next_sa_60 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                1
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_WAIT_4_CYCLE_START_CS
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_TENTATIVE_SYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> integration, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Sub-Action definition 61
next_sa_61 ==
    (
        /\ CM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles = (
                0
            )
        /\ SM_1_current_priority = (
                1
            )
        /\ SM_1_to_CM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock = (
                0
            )
        /\ SM_1_local_sync_membership = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer = (
                4
            )
        /\ SM_1_coldstart_priority = (
                1
            )
        /\ CM_1_local_integration_cycle = (
                0
            )
        /\ SM_1_local_integration_cycle = (
                0
            )
        /\ CM_1_local_timer = (
                0
            )
        /\ CM_1_state = (
                CM_UNSYNC
            )
        /\ dev_to_progress = (
                2
            )
        /\ SM_1_num_unstable_cycles = (
                0
            )
        /\ SM_1_local_async_membership = (
                <<FALSE>>
            )
        /\ SM_1_local_clock = (
                0
            )
        /\ SM_1_coldstart_ack_priority = (
                1
            )
        /\ SM_1_integration_priority = (
                1
            )
        /\ SM_1_state = (
                SM_TENTATIVE_SYNC
            )
        /\ flood_receive_1 = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out = (
                [priority |-> 1, msg_type |-> integration, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ SM_1_local_timer = (
                0
            )
        /\ CM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_num_stable_cycles' = (
                0
            )
        /\ SM_1_current_priority' = (
                1
            )
        /\ SM_1_to_CM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_to_SM_1_Link_out' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ CM_1_to_SM_1_Link_in' = (
                [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
            )
        /\ CM_1_local_clock' = (
                0
            )
        /\ SM_1_local_sync_membership' = (
                <<FALSE>>
            )
        /\ SM_1_priority_timer' = (
                4
            )
        /\ SM_1_coldstart_priority' = (
                1
            )
        /\ CM_1_local_integration_cycle' = (
                0
            )
        /\ SM_1_local_integration_cycle' = (
                0
            )
        /\ CM_1_local_timer' = (
                0
            )
        /\ CM_1_state' = (
                CM_UNSYNC
            )
        /\ dev_to_progress' = (
                2
            )
        /\ SM_1_num_unstable_cycles' = (
                0
            )
        /\ SM_1_local_async_membership' = (
                <<FALSE>>
            )
        /\ SM_1_local_clock' = (
                0
            )
        /\ SM_1_coldstart_ack_priority' = (
                1
            )
        /\ SM_1_integration_priority' = (
                1
            )
        /\ SM_1_state' = (
                SM_TENTATIVE_SYNC
            )
        /\ flood_receive_1' = (
                FALSE
            )
        /\ SM_1_to_CM_1_Link_out' = (
                [priority |-> 1, msg_type |-> integration, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
            )
        /\ SM_1_local_timer' = (
                0
            )
        /\ __trace_var_1779546546049278000' = (
            trace_def_1779546546049277000
            )'
        /\ __trace_var_1779546546049280000' = (
            trace_def_1779546546049279000
            )'
    )

\* TRACE Action Constraint definition traceExploreActionConstraint
action_constr_1779546546049283000 ==
<<
next_sa_0,
next_sa_1,
next_sa_2,
next_sa_3,
next_sa_4,
next_sa_5,
next_sa_6,
next_sa_7,
next_sa_8,
next_sa_9,
next_sa_10,
next_sa_11,
next_sa_12,
next_sa_13,
next_sa_14,
next_sa_15,
next_sa_16,
next_sa_17,
next_sa_18,
next_sa_19,
next_sa_20,
next_sa_21,
next_sa_22,
next_sa_23,
next_sa_24,
next_sa_25,
next_sa_26,
next_sa_27,
next_sa_28,
next_sa_29,
next_sa_30,
next_sa_31,
next_sa_32,
next_sa_33,
next_sa_34,
next_sa_35,
next_sa_36,
next_sa_37,
next_sa_38,
next_sa_39,
next_sa_40,
next_sa_41,
next_sa_42,
next_sa_43,
next_sa_44,
next_sa_45,
next_sa_46,
next_sa_47,
next_sa_48,
next_sa_49,
next_sa_50,
next_sa_51,
next_sa_52,
next_sa_53,
next_sa_54,
next_sa_55,
next_sa_56,
next_sa_57,
next_sa_58,
next_sa_59,
next_sa_60,
next_sa_61
>>[TLCGet("level")]
----

\* TRACE INIT definition traceExploreInit
init_1779546546049281000 ==
    /\ CM_1_local_sync_membership = (
            <<FALSE>>
        )
    /\ SM_1_num_stable_cycles = (
            0
        )
    /\ SM_1_current_priority = (
            1
        )
    /\ SM_1_to_CM_1_Link_in = (
            [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
        )
    /\ CM_1_to_SM_1_Link_out = (
            [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
        )
    /\ CM_1_local_async_membership = (
            <<FALSE>>
        )
    /\ CM_1_to_SM_1_Link_in = (
            [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
        )
    /\ CM_1_local_clock = (
            0
        )
    /\ SM_1_local_sync_membership = (
            <<FALSE>>
        )
    /\ SM_1_priority_timer = (
            4
        )
    /\ SM_1_coldstart_priority = (
            1
        )
    /\ CM_1_local_integration_cycle = (
            0
        )
    /\ SM_1_local_integration_cycle = (
            0
        )
    /\ CM_1_local_timer = (
            0
        )
    /\ CM_1_state = (
            CM_POWER_UP
        )
    /\ dev_to_progress = (
            1
        )
    /\ SM_1_num_unstable_cycles = (
            0
        )
    /\ SM_1_local_async_membership = (
            <<FALSE>>
        )
    /\ SM_1_local_clock = (
            0
        )
    /\ SM_1_coldstart_ack_priority = (
            1
        )
    /\ SM_1_integration_priority = (
            1
        )
    /\ SM_1_state = (
            SM_POWER_UP
        )
    /\ flood_receive_1 = (
            FALSE
        )
    /\ SM_1_to_CM_1_Link_out = (
            [priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
        )
    /\ SM_1_local_timer = (
            0
        )
    /\ __trace_var_1779546546049278000 = (
            trace_def_1779546546049277000
        )
    /\ __trace_var_1779546546049280000 = (
            trace_def_1779546546049279000
        )

----

\* TRACE NEXT definition traceExploreNext
next_1779546546049282000 ==
    \/ next_sa_0
    \/ next_sa_1
    \/ next_sa_2
    \/ next_sa_3
    \/ next_sa_4
    \/ next_sa_5
    \/ next_sa_6
    \/ next_sa_7
    \/ next_sa_8
    \/ next_sa_9
    \/ next_sa_10
    \/ next_sa_11
    \/ next_sa_12
    \/ next_sa_13
    \/ next_sa_14
    \/ next_sa_15
    \/ next_sa_16
    \/ next_sa_17
    \/ next_sa_18
    \/ next_sa_19
    \/ next_sa_20
    \/ next_sa_21
    \/ next_sa_22
    \/ next_sa_23
    \/ next_sa_24
    \/ next_sa_25
    \/ next_sa_26
    \/ next_sa_27
    \/ next_sa_28
    \/ next_sa_29
    \/ next_sa_30
    \/ next_sa_31
    \/ next_sa_32
    \/ next_sa_33
    \/ next_sa_34
    \/ next_sa_35
    \/ next_sa_36
    \/ next_sa_37
    \/ next_sa_38
    \/ next_sa_39
    \/ next_sa_40
    \/ next_sa_41
    \/ next_sa_42
    \/ next_sa_43
    \/ next_sa_44
    \/ next_sa_45
    \/ next_sa_46
    \/ next_sa_47
    \/ next_sa_48
    \/ next_sa_49
    \/ next_sa_50
    \/ next_sa_51
    \/ next_sa_52
    \/ next_sa_53
    \/ next_sa_54
    \/ next_sa_55
    \/ next_sa_56
    \/ next_sa_57
    \/ next_sa_58
    \/ next_sa_59
    \/ next_sa_60
    \/ next_sa_61


\* PROPERTY definition
prop_1779546546155329000 ==
~<>[](
CM_1_local_sync_membership = (
<<FALSE>>
)/\
SM_1_num_stable_cycles = (
0
)/\
SM_1_current_priority = (
1
)/\
SM_1_to_CM_1_Link_in = (
[priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
)/\
CM_1_to_SM_1_Link_out = (
[priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
)/\
CM_1_local_async_membership = (
<<FALSE>>
)/\
CM_1_to_SM_1_Link_in = (
[priority |-> 0, msg_type |-> quiet, integration_cycle |-> 0, membership_new |-> <<FALSE>>]
)/\
CM_1_local_clock = (
0
)/\
SM_1_local_sync_membership = (
<<FALSE>>
)/\
SM_1_priority_timer = (
4
)/\
SM_1_coldstart_priority = (
1
)/\
CM_1_local_integration_cycle = (
0
)/\
SM_1_local_integration_cycle = (
0
)/\
CM_1_local_timer = (
0
)/\
CM_1_state = (
CM_UNSYNC
)/\
dev_to_progress = (
2
)/\
SM_1_num_unstable_cycles = (
0
)/\
SM_1_local_async_membership = (
<<FALSE>>
)/\
SM_1_local_clock = (
0
)/\
SM_1_coldstart_ack_priority = (
1
)/\
SM_1_integration_priority = (
1
)/\
SM_1_state = (
SM_TENTATIVE_SYNC
)/\
flood_receive_1 = (
FALSE
)/\
SM_1_to_CM_1_Link_out = (
[priority |-> 1, msg_type |-> integration, integration_cycle |-> 0, membership_new |-> <<TRUE>>]
)/\
SM_1_local_timer = (
0
)
)
----

=============================================================================
\* Modification History
\* Created Sat May 23 08:29:06 MDT 2026 by chase
