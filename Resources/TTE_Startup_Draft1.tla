------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, Utility

\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };
\* @typeAlias: TYPE_CONNECTION = <<TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE>>;

        
CONSTANT 
\* @type: Bool;
cm_poweron_timeout   


VARIABLES
\* @type: Int -> TYPE_MESSAGE;
CM_1_messages_in,
\* @type: Int -> TYPE_MESSAGE;
CM_1_messages_out

 
VARIABLES 
\* @type: Int;
SM_1_current_priority, 
\* @type: Int;
SM_1_priority_timer, 
\* @type: Str;
SM_1_state, 
\* @type: Int;
SM_1_local_clock, 
\* @type: Int;
SM_1_local_integration_cycle, 
\* @type: Int -> Bool;
SM_1_local_async_membership, 
\* @type: Int -> Bool;
SM_1_local_sync_membership, 
\* @type: Int;
SM_1_local_timer, 
\* @type: Int;
SM_1_num_stable_cycles, 
\* @type: Int;
SM_1_num_unstable_cycles, 
\* @type: Bool;
flood_receive_1,
\* @type: Int;
SM_1_integration_priority,
\* @type: Int;
SM_1_coldstart_priority,
\* @type: Int;
SM_1_coldstart_ack_priority

VARIABLES 
\* @type: Int;
SM_2_current_priority, 
\* @type: Int;
SM_2_priority_timer, 
\* @type: Str;
SM_2_state, 
\* @type: Int;
SM_2_local_clock, 
\* @type: Int;
SM_2_local_integration_cycle, 
\* @type: Int -> Bool;
SM_2_local_async_membership, 
\* @type: Int -> Bool;
SM_2_local_sync_membership, 
\* @type: Int;
SM_2_local_timer, 
\* @type: Int;
SM_2_num_stable_cycles, 
\* @type: Int;
SM_2_num_unstable_cycles, 
\* @type: Bool;
flood_receive_2,
\* @type: Int;
SM_2_integration_priority,
\* @type: Int;
SM_2_coldstart_priority,
\* @type: Int;
SM_2_coldstart_ack_priority

VARIABLES 
\* @type: Int;
SM_3_current_priority, 
\* @type: Int;
SM_3_priority_timer, 
\* @type: Str;
SM_3_state, 
\* @type: Int;
SM_3_local_clock, 
\* @type: Int;
SM_3_local_integration_cycle, 
\* @type: Int -> Bool;
SM_3_local_async_membership, 
\* @type: Int -> Bool;
SM_3_local_sync_membership, 
\* @type: Int;
SM_3_local_timer, 
\* @type: Int;
SM_3_num_stable_cycles, 
\* @type: Int;
SM_3_num_unstable_cycles, 
\* @type: Bool;
flood_receive_3,
\* @type: Int;
SM_3_integration_priority,
\* @type: Int;
SM_3_coldstart_priority,
\* @type: Int;
SM_3_coldstart_ack_priority

VARIABLES 
\* @type: Int;
SM_4_current_priority, 
\* @type: Int;
SM_4_priority_timer, 
\* @type: Str;
SM_4_state, 
\* @type: Int;
SM_4_local_clock, 
\* @type: Int;
SM_4_local_integration_cycle, 
\* @type: Int -> Bool;
SM_4_local_async_membership, 
\* @type: Int -> Bool;
SM_4_local_sync_membership, 
\* @type: Int;
SM_4_local_timer, 
\* @type: Int;
SM_4_num_stable_cycles, 
\* @type: Int;
SM_4_num_unstable_cycles, 
\* @type: Bool;
flood_receive_4,
\* @type: Int;
SM_4_integration_priority,
\* @type: Int;
SM_4_coldstart_priority,
\* @type: Int;
SM_4_coldstart_ack_priority




\* SM Constants
CONSTANTS 
\* @type: Bool;
start_SM_INTEGRATE, 
\* @type: Bool;
start_SM_UNSYNC, 
\* @type: Bool;
start_SM_FLOOD, 
\* @type: Bool;
start_SM_WAIT_4_CYCLE_START_CS, 
\* @type: Bool;
start_SM_TENTATIVE_SYNC, 
\* @type: Bool;
start_SM_SYNC, 
\* @type: Bool;
start_SM_STABLE 

CONSTANTS 
\* @type: Str;
SM_POWER_UP, 
\* @type: Str;
SM_INTEGRATE, 
\* @type: Str;
SM_UNSYNC, 
\* @type: Str;
SM_FLOOD, 
\* @type: Str;
SM_WAIT_4_CYCLE_START_CS, 
\* @type: Str;
SM_TENTATIVE_SYNC, 
\* @type: Str;
SM_SYNC, 
\* @type: Str;
SM_STABLE

CONSTANT 
\* @type: Int;
sm_integrate_to_sync_threshold
CONSTANT 
\* @type: Int;
sm_unsync_to_sync_threshold
CONSTANT 
\* @type: Int;
sm_tentative_to_sync_threshold
CONSTANT 
\* @type: Int;
sm_sync_to_unsync_threshold_async
CONSTANT 
\* @type: Int;
sm_sync_to_sync_threshold
CONSTANT 
\* @type: Int;
sm_stable_to_unsync_threshold_async
CONSTANT 
\* @type: Int;
sm_stable_to_sync_threshold 
CONSTANT 
\* @type: Int;
sm_cs_offset_timeout 
CONSTANT 
\* @type: Int;
sm_ca_offset_timeout 
CONSTANT 
\* @type: Int;
num_stable_cycles
CONSTANT 
\* @type: Int;
num_unstable_cycles 
CONSTANT 
\* @type: Bool;
sm_poweron_timeout
CONSTANT 
\* @type: Bool;
sm_sleep_timeout

CONSTANTS
\* @type: Int;
sm_integrate_to_wait_threshold,
\* @type: Int;
sm_unsync_to_tentative_threshold


CONSTANT 
\* @type: Int;
sm_listen_timeout
CONSTANT 
\* @type: Int;
sm_restart_timeout
CONSTANT 
\* @type: Int;
sm_coldstart_timeout
CONSTANT 
\* @type: Int;
sm_priority_timeout


CONSTANTS
\* @type: Int;
cm_integrate_to_sync_threshold,
\* @type: Int;
cm_integrate_to_wait_threshold,
\* @type: Int; 
cm_unsync_to_sync_threshold,
\* @type: Int; 
cm_unsync_to_tentative_threshold,
\* @type: Int; 
cm_tentative_to_unsync_threshold_async,
\* @type: Int; 
cm_tentative_to_unsync_threshold_sync,
\* @type: Int; 
cm_tentative_to_sync_threshold,
\* @type: Int; 
cm_sync_to_unsync_threshold,
\* @type: Int; 
cm_sync_to_sync_threshold,
\* @type: Int;
cm_compress_int,
\* @type: Int;
cm_listen_timeout


\* CM Constants
CONSTANTS 
\* @type: Str;
CM_POWER_UP,
\* @type: Str;
CM_INTEGRATE, 
\* @type: Str;
CM_UNSYNC, 
\* @type: Str;
CM_TENTATIVE_SYNC, 
\* @type: Str;
CM_SYNC

VARIABLES 
\* @type: Int -> Bool;
CM_1_local_sync_membership, 
\* @type: Int -> Bool;
CM_1_local_async_membership, 
\* @type: Int;
CM_1_local_timer, 
\* @type: Int;
CM_1_local_clock, 
\* @type: Str;
CM_1_state, 
\* @type: Int;
CM_1_local_integration_cycle



VARIABLES 
\* @type: TYPE_MESSAGE;
SM_1_Link_in,
\* @type: TYPE_MESSAGE;
SM_1_Link_out,
\* @type: TYPE_MESSAGE;
SM_2_Link_in,
\* @type: TYPE_MESSAGE;
SM_2_Link_out,
\* @type: TYPE_MESSAGE;
SM_3_Link_in,
\* @type: TYPE_MESSAGE;
SM_3_Link_out,
\* @type: TYPE_MESSAGE;
SM_4_Link_in,
\* @type: TYPE_MESSAGE;
SM_4_Link_out


SM_1_vars == <<SM_1_Link_in, SM_1_Link_out, SM_1_integration_priority, SM_1_coldstart_priority, SM_1_coldstart_ack_priority, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>
SM_2_vars == <<SM_2_Link_in, SM_2_Link_out, SM_2_integration_priority, SM_2_coldstart_priority, SM_2_coldstart_ack_priority, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2>>
SM_3_vars == <<SM_3_Link_in, SM_3_Link_out, SM_3_integration_priority, SM_3_coldstart_priority, SM_3_coldstart_ack_priority, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3>>
SM_4_vars == <<SM_4_Link_in, SM_4_Link_out, SM_4_integration_priority, SM_4_coldstart_priority, SM_4_coldstart_ack_priority, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4>>

SM_1_vars_except_in     == <<SM_1_Link_out, SM_1_integration_priority, SM_1_coldstart_priority, SM_1_coldstart_ack_priority, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>
SM_2_vars_except_in     == <<SM_2_Link_out, SM_2_integration_priority, SM_2_coldstart_priority, SM_2_coldstart_ack_priority, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2>>
SM_3_vars_except_in     == <<SM_3_Link_out, SM_3_integration_priority, SM_3_coldstart_priority, SM_3_coldstart_ack_priority, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3>>
SM_4_vars_except_in     == <<SM_4_Link_out, SM_4_integration_priority, SM_4_coldstart_priority, SM_4_coldstart_ack_priority, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4>>

CM_1_vars == <<CM_1_messages_in, CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>                
CM_1_vars_except_in == <<CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>                

allVars == <<SM_1_vars, SM_2_vars, SM_3_vars, SM_4_vars, CM_1_vars>>


SM_1 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 1, 
        SM_default_priority <- 1,
        
        sm_channel_1_in <- SM_1_Link_in,
        sm_channel_1_out <- SM_1_Link_out,
        
        SM_current_priority <- SM_1_current_priority,
        SM_state <- SM_1_state,
        SM_local_clock <- SM_1_local_clock,
        SM_local_integration_cycle <- SM_1_local_integration_cycle,
        SM_local_async_membership <- SM_1_local_async_membership,
        SM_local_sync_membership <- SM_1_local_sync_membership,
        SM_local_timer <- SM_1_local_timer,
        SM_num_stable_cycles <- SM_1_num_stable_cycles,
        SM_num_unstable_cycles <- SM_1_num_unstable_cycles,
        flood_receive <- flood_receive_1,
        SM_priority_timer <- SM_1_priority_timer,
        
        SM_integration_priority <- SM_1_integration_priority,
        SM_coldstart_priority <- SM_1_coldstart_priority,
        SM_coldstart_ack_priority <- SM_1_coldstart_ack_priority,
        
        all_Ignore_vars <- <<CM_1_vars, SM_2_vars, SM_3_vars, SM_4_vars, SM_1_Link_in>>


SM_2 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 2, 
        SM_default_priority <- 1,
        
        sm_channel_1_in <- SM_2_Link_in,
        sm_channel_1_out <- SM_2_Link_out,
        
        SM_current_priority <- SM_2_current_priority,
        SM_state <- SM_2_state,
        SM_local_clock <- SM_2_local_clock,
        SM_local_integration_cycle <- SM_2_local_integration_cycle,
        SM_local_async_membership <- SM_2_local_async_membership,
        SM_local_sync_membership <- SM_2_local_sync_membership,
        SM_local_timer <- SM_2_local_timer,
        SM_num_stable_cycles <- SM_2_num_stable_cycles,
        SM_num_unstable_cycles <- SM_2_num_unstable_cycles,
        flood_receive <- flood_receive_2,
        SM_priority_timer <- SM_2_priority_timer,
        
        SM_integration_priority <- SM_2_integration_priority,
        SM_coldstart_priority <- SM_2_coldstart_priority,
        SM_coldstart_ack_priority <- SM_2_coldstart_ack_priority,

        all_Ignore_vars <- <<CM_1_vars, SM_1_vars, SM_3_vars, SM_4_vars, SM_2_Link_in>>
        
        
SM_3 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 3, 
        SM_default_priority <- 1,
        
        sm_channel_1_in <- SM_3_Link_in,
        sm_channel_1_out <- SM_3_Link_out,
        
        SM_current_priority <- SM_3_current_priority,
        SM_state <- SM_3_state,
        SM_local_clock <- SM_3_local_clock,
        SM_local_integration_cycle <- SM_3_local_integration_cycle,
        SM_local_async_membership <- SM_3_local_async_membership,
        SM_local_sync_membership <- SM_3_local_sync_membership,
        SM_local_timer <- SM_3_local_timer,
        SM_num_stable_cycles <- SM_3_num_stable_cycles,
        SM_num_unstable_cycles <- SM_3_num_unstable_cycles,
        flood_receive <- flood_receive_3,
        SM_priority_timer <- SM_3_priority_timer,
        
        SM_integration_priority <- SM_3_integration_priority,
        SM_coldstart_priority <- SM_3_coldstart_priority,
        SM_coldstart_ack_priority <- SM_3_coldstart_ack_priority,

        all_Ignore_vars <- <<CM_1_vars, SM_1_vars, SM_2_vars, SM_4_vars, SM_3_Link_in>>
        

SM_4 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 4, 
        SM_default_priority <- 1,
        
        sm_channel_1_in <- SM_4_Link_in,
        sm_channel_1_out <- SM_4_Link_out,
        
        SM_current_priority <- SM_4_current_priority,
        SM_state <- SM_4_state,
        SM_local_clock <- SM_4_local_clock,
        SM_local_integration_cycle <- SM_4_local_integration_cycle,
        SM_local_async_membership <- SM_4_local_async_membership,
        SM_local_sync_membership <- SM_4_local_sync_membership,
        SM_local_timer <- SM_4_local_timer,
        SM_num_stable_cycles <- SM_4_num_stable_cycles,
        SM_num_unstable_cycles <- SM_4_num_unstable_cycles,
        flood_receive <- flood_receive_4,
        SM_priority_timer <- SM_4_priority_timer,
        
        SM_integration_priority <- SM_4_integration_priority,
        SM_coldstart_priority <- SM_4_coldstart_priority,
        SM_coldstart_ack_priority <- SM_4_coldstart_ack_priority,

        all_Ignore_vars <- <<CM_1_vars, SM_1_vars, SM_2_vars, SM_3_vars, SM_4_Link_in>>
      

CM_1 == INSTANCE CM WITH 
        cm_master_id <- 1, 
        cm_my_priority <- 1,
        
        cm_message_in <- CM_1_messages_in, 
        cm_message_out <- CM_1_messages_out,
        
        CM_local_sync_membership <- CM_1_local_sync_membership,
        CM_local_async_membership <- CM_1_local_async_membership,
        CM_local_timer <- CM_1_local_timer,
        CM_local_clock <- CM_1_local_clock,
        CM_state <- CM_1_state,
        CM_local_integration_cycle <- CM_1_local_integration_cycle,
        all_Ignore_vars <- <<SM_1_vars, SM_2_vars, SM_3_vars, SM_4_vars, CM_1_messages_in>>
   

\*--------------------------------------------------
\* Round-Robin Device Servicing
\*-------------------------------------------------- 
VARIABLE 
\* @type: Int;
dev_to_progress


Link_Updates ==
    /\ CM_1_messages_in' = [CM_1_messages_in EXCEPT ![1] = SM_1_Link_out, 
                                                    ![2] = SM_2_Link_out,
                                                    ![3] = SM_3_Link_out,
                                                    ![4] = SM_4_Link_out]
    /\ SM_1_Link_in' = CM_1_messages_out[1]
    /\ SM_2_Link_in' = CM_1_messages_out[2]
    /\ SM_3_Link_in' = CM_1_messages_out[3]
    /\ SM_4_Link_in' = CM_1_messages_out[4]
    /\ UNCHANGED <<SM_1_vars_except_in, SM_2_vars_except_in, SM_3_vars_except_in, SM_4_vars_except_in, CM_1_vars_except_in>>
    

DeviceNext ==
    \/ /\ dev_to_progress = 0
       /\ Link_Updates
       /\ dev_to_progress' = 1

    \/ /\ dev_to_progress = 1
       /\ SM_1!SM_Next_State
       /\ dev_to_progress' = 2
       
    \/ /\ dev_to_progress = 2
       /\ SM_2!SM_Next_State
       /\ dev_to_progress' = 3
       
    \/ /\ dev_to_progress = 3
       /\ SM_3!SM_Next_State
       /\ dev_to_progress' = 4
       
    \/ /\ dev_to_progress = 4
       /\ SM_4!SM_Next_State
       /\ dev_to_progress' = 5

    \/ /\ dev_to_progress = 5
       /\ CM_1!CM_Next_State
       /\ dev_to_progress' = 0



\*--------------------------------------------------
\* Top-Level Specification
\*--------------------------------------------------
Top_Init ==
        /\ SM_1!SM_Init
        /\ SM_2!SM_Init
        /\ SM_3!SM_Init
        /\ SM_4!SM_Init
        /\ CM_1!CM_Init
        /\ dev_to_progress = 1

Top_Next ==  DeviceNext

\* Forces Model to Progress. Avoids 'stuttering' step.
Top_Next_Fairness == WF_allVars(Top_Next)
                     
Top_Spec == 
    /\ Top_Init
    /\ [][Top_Next]_allVars
\*    /\ Top_Next_Fairness
    


\*--------------------------------------------------
\* Properties to Check (Apalache)
\*--------------------------------------------------

Temporal_Test1 == <>(SM_1_state = SM_SYNC)
\*    /\ Top_Next_Fairness
\*    /\ <>(SM_1_state = SM_SYNC)


\*Used to check if 'k' # of steps is sufficient to check the temporal property
\*Invariant_Test1 == (SM_2_state /= SM_SYNC \/ SM_1_state /= SM_SYNC \/ CM_1_state /= CM_SYNC)

Invariant_Test1 == (SM_1_state /= SM_FLOOD)



=============================================================================
\* Modification History
\* Last modified Mon May 25 17:10:58 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase


