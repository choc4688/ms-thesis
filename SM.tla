--------------------------------- MODULE SM ---------------------------------

EXTENDS Utility

\* SM Definitions


\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };


CONSTANTS start_SM_INTEGRATE, start_SM_UNSYNC, start_SM_FLOOD, start_SM_WAIT_4_CYCLE_START_CS, start_SM_TENTATIVE_SYNC, start_SM_SYNC, start_SM_STABLE 

\* SM threshold values (High Integrity and 2 Fault Tolerance case)
CONSTANT sm_integrate_to_sync_threshold
\*sm_integrate_to_wait_threshold == max_SM
CONSTANT sm_unsync_to_sync_threshold
\*sm_unsync_to_tentative_threshold == max_SM
CONSTANT sm_tentative_to_sync_threshold
CONSTANT sm_sync_to_unsync_threshold_async
CONSTANT sm_sync_to_sync_threshold
CONSTANT sm_stable_to_unsync_threshold_async
CONSTANT sm_stable_to_sync_threshold 
CONSTANT sm_integrate_to_wait_threshold
CONSTANT sm_unsync_to_tentative_threshold


CONSTANT num_stable_cycles \* Number of stable integration cycles required for transition to SM_STABLE state
CONSTANT num_unstable_cycles \* Number of unstable integration cycles required, before transition to SM_UNSYNC or SM_INTEGRATE state

CONSTANT sm_listen_timeout
CONSTANT sm_restart_timeout
CONSTANT sm_coldstart_timeout
CONSTANT sm_priority_timeout


CONSTANT sm_cs_offset_timeout \* Timeout for SM_FLOOD state
CONSTANT sm_ca_offset_timeout \* Timeout for SM_WAIT_4_CYCLE_START_CS state


CONSTANTS SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE
TYPE_SM_states == {SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE}


VARIABLES sm_channel_1_in, sm_channel_1_out





\*===============================================================================
CONSTANT sm_master_id
CONSTANT SM_default_priority


\*INPUTS
\*VARIABLE SM_current_priority \* Current priority value from priority filter
VARIABLE sm_poweron_timeout \* Input from test_generator module. If true, then SM will poweron
VARIABLE sm_sleep_timeout \* Input from test_generator module. If true, then SM will go to sleep

\*OUTPUTS
VARIABLE SM_state
VARIABLE SM_local_clock
VARIABLE SM_local_integration_cycle
VARIABLE SM_local_async_membership \* SMs not in sync with myself
VARIABLE SM_local_sync_membership \*SMs in sync with myself


\*LOCAL
VARIABLE SM_local_timer
VARIABLE SM_num_stable_cycles \* Number of stable cycles encountered
VARIABLE SM_num_unstable_cycles \* Number of unstable cycles encountered
VARIABLE flood_receive 
\* ^ Actual variables used in state transitions


\* '==' Operator has no domain. Can call with ()
\* Function has a specified domain like [x \in S] == ...


VARIABLE SM_current_priority \* Current priority value for the SM
VARIABLE SM_priority_timer


coldstart_ack_pending == 
            \/ (sm_channel_1_in.msg_type = coldstart_ack)
            \* (sm_channel_2_in.msg_type = coldstart_ack), etc.
       
  
\* High-Integrity Version     
coldstart_pending ==
            /\ (sm_channel_1_in.msg_type = coldstart)
            /\ (\E id \in TYPE_SM_ids : 
                            /\ sm_channel_1_in.membership_new[id]
                            /\ id /= sm_master_id
               )
    
\* Standard Integrity Version
\*coldstart_pending ==
\*            \/ (sm_channel_1_in.msg_type = coldstart)
\*            \* (sm_channel_2_in.msg_type = coldstart), etc.

            
integration_pending == 
            \/ (sm_channel_1_in.msg_type = integration)
            \* (sm_channel_2_in.msg_type = integration), etc.


\*===============================================================================
\* SM Input Msg Priority Module
\*===============================================================================

VARIABLE SM_coldstart_priority
VARIABLE SM_coldstart_ack_priority
VARIABLE SM_integration_priority


In_Pri_Update_Init == 
            /\ SM_coldstart_priority = 1
            /\ SM_coldstart_ack_priority = 1
            /\ SM_integration_priority = 1
            

CS_Update ==
        IF coldstart_pending
        THEN 
            IF (sm_channel_1_in.msg_type = coldstart) /\ (sm_channel_1_in.priority > SM_coldstart_priority) \*/\ (sm_channel_1_in.priority > all other channels that have CS frames currently . . .
            THEN SM_coldstart_priority' = sm_channel_1_in.priority
            ELSE SM_coldstart_priority' = SM_coldstart_priority
        ELSE SM_coldstart_priority' = SM_coldstart_priority
            
            
CA_Update == 
        IF coldstart_ack_pending
        THEN 
            IF (sm_channel_1_in.msg_type = coldstart_ack) /\ (sm_channel_1_in.priority > SM_coldstart_ack_priority) \*/\ (sm_channel_1_in.priority > all other channels that have CA frames currently . . .
            THEN SM_coldstart_ack_priority' = sm_channel_1_in.priority
            ELSE SM_coldstart_ack_priority' = SM_coldstart_ack_priority
        ELSE SM_coldstart_ack_priority' = SM_coldstart_ack_priority
        
IN_Update ==      
        IF integration_pending
        THEN
            IF (sm_channel_1_in.msg_type = integration) /\ (sm_channel_1_in.priority > SM_coldstart_ack_priority) \*/\ (sm_channel_1_in.priority > all other channels that have CA frames currently . . .
            THEN SM_integration_priority' = sm_channel_1_in.priority
            ELSE SM_integration_priority' = SM_integration_priority
        ELSE SM_integration_priority' = SM_integration_priority
        
In_Pri_Update_Next ==
        /\ CS_Update
        /\ CA_Update
        /\ IN_Update
        
        
SM_new_priority == \* New priority to which current priority should be updated
            IF SM_coldstart_priority >= SM_coldstart_ack_priority /\ SM_coldstart_priority >= SM_integration_priority
            THEN SM_coldstart_priority
            ELSE
                IF SM_coldstart_ack_priority >= SM_coldstart_priority /\ SM_coldstart_ack_priority >= SM_integration_priority
                THEN SM_coldstart_ack_priority
                ELSE SM_integration_priority

\*===============================================================================
\* -----------------------
\*===============================================================================

max_message(integration_priority) ==
        
        IF 
            (
                /\ sm_channel_1_in.msg_type = integration
                /\ sm_channel_1_in.priority = integration_priority
\*                /\ (
\*                        \/ mem2nat(sm_channel_1_in.membership_new) >= mem2nat(sm_channel_2_in.membership_new)
\*                        \/ sm_channel_2_in.priority < integration_priority
\*                    )
\*                /\ (
\*                        . . .
\*                    ) 
            )
        THEN sm_channel_1_in
        
        ELSE
            \* Check other channels
            empty_message



best_in_message ==
            LET
                priority_to_find == SM_integration_priority
            IN
                IF priority_to_find >= SM_current_priority
                THEN
                    max_message(priority_to_find)
                ELSE empty_message



current_async_channel_1 ==
                (
                    /\ sm_channel_1_in.priority >= SM_current_priority
                    /\ sm_channel_1_in.msg_type = integration
                    
                                                                \* This is for SM who's ID is 1. That's the # that goes in as the index in the line below.*******************
                    /\ sm_channel_1_in.membership_new[1] = TRUE \* Will need to replicate per SM but keep channel the same
                    
                    \*Actual async check:
                    /\  (    
                            \/ sm_channel_1_in.integration_cycle /= SM_local_integration_cycle 
                            \/ ((sm_channel_1_in.integration_cycle = SM_local_integration_cycle) /\ (SM_local_clock /= sm_receive_int))
                         )    
                 )

      
\* @type: () => Seq(Bool);         
current_async == 
    <<
                (
                    /\ sm_channel_1_in.priority >= SM_current_priority
                    /\ sm_channel_1_in.msg_type = integration
                    
                                                                \* This is for SM who's ID is 1. That's the # that goes in as the index in the line below.*******************
                    /\ sm_channel_1_in.membership_new[1] = TRUE \* Will need to replicate per SM but keep channel the same
                    
                    \*Actual async check:
                    /\  (    
                            \/ sm_channel_1_in.integration_cycle /= SM_local_integration_cycle 
                            \/ ((sm_channel_1_in.integration_cycle = SM_local_integration_cycle) /\ (SM_local_clock /= sm_receive_int))
                         )    
                 )
                 
                 \* . . .
    >>
            


\*===============================================================================
\* SM Priority Filter Module
\*===============================================================================

SM_Priority_Init ==
\*        /\ sm_master_id = 1
\*        /\ SM_default_priority = 1 \* ***?
        /\ SM_priority_timer = sm_priority_timeout
        /\ SM_current_priority = SM_default_priority



SM_Priority_Trans_1_Guard == SM_state = SM_POWER_UP

SM_Priority_Trans_2_Guard == 
        /\ SM_state /= SM_POWER_UP
        /\ SM_priority_timer = 0
        /\ SM_new_priority < SM_current_priority



SM_Priority_Trans_1 == 
        /\ SM_Priority_Trans_1_Guard
        
        /\ SM_current_priority' = SM_default_priority
        /\ SM_priority_timer' = sm_priority_timeout
        
        
SM_Priority_Trans_2 == 
        /\ SM_Priority_Trans_2_Guard
        
        /\ SM_current_priority' = 1
        /\ SM_priority_timer' = sm_priority_timeout
   
        
SM_Priority_Trans_3 ==
        /\ SM_current_priority' = IF SM_new_priority >= SM_current_priority THEN SM_new_priority ELSE SM_current_priority
        /\ SM_priority_timer' = IF SM_new_priority >= SM_current_priority THEN sm_priority_timeout ELSE decrement_timer(SM_priority_timer)



SM_Priority_Next ==
          IF SM_Priority_Trans_1_Guard
          THEN SM_Priority_Trans_1
          ELSE
            IF SM_Priority_Trans_2_Guard
            THEN SM_Priority_Trans_2
            ELSE SM_Priority_Trans_3

                                         


\*===============================================================================
\* Local Operators
\*===============================================================================                                                                                    

\* @type: (Bool) => Bool;
cs_ignore_states_ca(ca_pending) == ca_pending

\* @type: (Bool, Bool) => Bool;
cs_ignore_states_cs(ca_pending, cs_pending) == ca_pending /\ cs_pending

\* @type: (Bool, Bool, Int, Int, Int) => Bool;
cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) ==
       \/ ~ca_pending 
       \/ (ca_pending /\ ~cs_pending /\ (SM_int_pri > SM_ca_pri))
       \/ (ca_pending /\ cs_pending /\ (SM_int_pri > SM_ca_pri \/ SM_cs_pri > SM_ca_pri))
       
\* @type: (Bool, Bool, Int, Int, Int, TYPE_MESSAGE) => Bool;
cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) ==
        \/ (ca_pending /\ cs_pending /\ SM_cs_pri > SM_int_pri /\ SM_cs_pri > SM_ca_pri)
        \/ (~ca_pending /\ cs_pending /\ SM_cs_pri > SM_int_pri)
        \/ (~ca_pending /\ ~cs_pending /\ best_in_msg.msg_type /= integration)
        
\* @type: (Bool, Bool, Int, Int, Int) => Bool;
wait_flood_unsync_ca(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) ==
        /\ ca_pending
        /\  (
                \/ ~cs_pending 
                \/ (cs_pending /\ SM_ca_pri > SM_int_pri /\ SM_ca_pri > SM_cs_pri)
                \/ (cs_pending /\ SM_int_pri > SM_cs_pri /\ SM_ca_pri > SM_cs_pri)
            )
   
\* @type: (Bool) => Bool;        
wait_flood_unsync_cs(cs_pending) == cs_pending

\* @type: (Bool, Bool, Int, Int, Int) => Bool;
unsync_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) ==
        \/ ~ca_pending
        \/ (ca_pending /\ ~cs_pending /\ SM_int_pri > SM_ca_pri)
        \/ (ca_pending /\ cs_pending /\ SM_int_pri > SM_ca_pri /\ SM_int_pri > SM_cs_pri)
        \/ (ca_pending /\ cs_pending /\ (SM_int_pri > SM_ca_pri \/ SM_cs_pri > SM_ca_pri))
 
\* @type: (Bool, Bool, Int, Int, Int) => Bool;       
wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) ==
        \/ (~ca_pending /\ cs_pending /\ SM_int_pri > SM_cs_pri)
        \/ (ca_pending /\ cs_pending /\ SM_int_pri > SM_cs_pri /\ SM_int_pri > SM_ca_pri)
        \/ (~ca_pending /\ ~cs_pending)

\* @type: (Bool, Bool, TYPE_MESSAGE) => Bool;        
unsync_ignore(ca_pending, cs_pending, best_in_msg) ==
        ~ca_pending /\ ~cs_pending /\ best_in_msg.msg_type /= integration





\* <<...>> = Ordered tuple / sequence of elements
all_SM_vars == 
                << 
\*                sm_message_in, 
\*                sm_message_out,
                
                sm_channel_1_in,
                sm_channel_1_out,
                
                SM_current_priority, 
                sm_poweron_timeout, 
                sm_sleep_timeout, 
                SM_state,
                SM_local_clock,
                SM_local_integration_cycle,
                SM_local_async_membership,
                SM_local_sync_membership,
                SM_local_timer,
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id              
                >>    
                
VARIABLE all_Ignore_vars

  
\*===============================================================================
\* SM Init & Transitions
\*===============================================================================

SM_Init ==  /\ SM_state = SM_POWER_UP
            /\ SM_local_timer = 0
            /\ SM_local_clock = 0
            /\ SM_local_integration_cycle = 0
            /\ SM_local_sync_membership = empty_membership
            /\ SM_local_async_membership = empty_membership
\*            /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive = FALSE
            /\ SM_num_stable_cycles = 0
            /\ SM_num_unstable_cycles = 0
            /\ SM_current_priority = 1
\*            /\ sm_message_in = [ch \in TYPE_CM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]

            /\ sm_channel_1_in = empty_message
            /\ sm_channel_1_out = empty_message

           
            /\ SM_Priority_Init
            /\ In_Pri_Update_Init
            
            

\* Named guarded transition. 
SM_Trans_POWER_UP_1 == 
            /\ SM_state = SM_POWER_UP \* Guard
            /\ sm_poweron_timeout = FALSE \* Guard
            /\ sm_sleep_timeout = FALSE \* Guard
            
            /\ SM_state' = SM_POWER_UP \* Action
            
            /\ UNCHANGED << 
\*                sm_message_out, 
                sm_channel_1_out,

                SM_current_priority, 
                SM_local_clock,
                SM_local_integration_cycle,
                SM_local_async_membership,
                SM_local_sync_membership,
                SM_local_timer,
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars                 
                >>

SM_Trans_POWER_UP_2 == 
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = FALSE 
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED << 
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars               
                >>
            
SM_Trans_POWER_UP_3 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_INTEGRATE = TRUE
            
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = sm_listen_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership'  = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED << 
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>
            
            
SM_Trans_POWER_UP_4 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_UNSYNC = TRUE
            
            /\ SM_state' = SM_UNSYNC
                \* ':' = such that
            /\ \E x \in TYPE_timer : \* Used for Guarded Non-Det Assignment
                (
                    /\ x >= 0 \* Guard
                    /\ x <= sm_coldstart_timeout \* Guard
                    /\ SM_local_timer' = x \* Action: Non-Deterministic Assignment
                )
            /\ \E x \in TYPE_time :
                (
                    /\ x >= 0
                    /\ x <= integration_cycle_duration - 1
                    /\ SM_local_clock' = x
                )
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership'  = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars               
                >>


SM_Trans_POWER_UP_5 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_FLOOD = TRUE 
            
            /\ SM_state' = SM_FLOOD
            /\ \E x \in TYPE_timer :
                (
                    /\ x >= 0
                    /\ x <= sm_cs_offset_timeout
                    /\ SM_local_timer' = x
                )
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership'  = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ \E x \in BOOLEAN : flood_receive' = x    
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars               
                >>  
            
            
SM_Trans_POWER_UP_6 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_WAIT_4_CYCLE_START_CS = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ \E x \in TYPE_timer :
                (
                    /\ x >= 0
                    /\ x <= sm_ca_offset_timeout
                    /\ SM_local_timer' = x
                )
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership'  = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars               
                >>
            
SM_Trans_POWER_UP_7 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_TENTATIVE_SYNC = TRUE
            
            /\ SM_state' = SM_TENTATIVE_SYNC
            /\ SM_local_timer' = 0
            /\ \E x \in TYPE_time :
                (
                    /\ x >= 0
                    /\ x <= integration_cycle_duration - 1
                    /\ SM_local_clock' = x
                )
            /\ \E x \in TYPE_integration_cycles :
                (
                    /\ x >= 0
                    /\ x <= max_integration_cycle - 1
                    /\ SM_local_integration_cycle' = x
                )
            /\ \E x \in TYPE_membership : SM_local_sync_membership' = x
            /\ \E x \in TYPE_membership : SM_local_async_membership' = x
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars                
                >>
            
            
SM_Trans_POWER_UP_8 ==
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE 
            /\ start_SM_SYNC = TRUE
            
            /\ SM_state' = SM_SYNC
            /\ SM_local_timer' = 0
            /\ \E x \in TYPE_time :
                (
                    /\ x >= 0
                    /\ x <= integration_cycle_duration - 1
                    /\ SM_local_clock' = x
                )
            /\ \E x \in TYPE_integration_cycles :
                (
                    /\ x >= 0
                    /\ x <= max_integration_cycle - 1
                    /\ SM_local_integration_cycle' = x
                )
            /\ \E x \in TYPE_membership : SM_local_sync_membership' = x
            /\ \E x \in TYPE_membership : SM_local_async_membership' = x
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >> 


SM_Trans_POWER_UP_9 == 
            /\ SM_state = SM_POWER_UP 
            /\ sm_poweron_timeout = TRUE
            /\ start_SM_STABLE = TRUE
            
            /\ SM_state' = SM_STABLE
            /\ SM_local_timer' = 0
            /\ \E x \in TYPE_time :
                (
                    /\ x >= 0
                    /\ x <= integration_cycle_duration - 1
                    /\ SM_local_clock' = x
                )
            /\ \E x \in TYPE_integration_cycles :
                (
                    /\ x >= 0
                    /\ x <= max_integration_cycle - 1
                    /\ SM_local_integration_cycle' = x
                )           
            /\ \E x \in TYPE_membership : SM_local_sync_membership' = x
            /\ \E x \in TYPE_membership : SM_local_async_membership' = x
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE   
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars               
                >>     

\* End of transitions from SM_POWER_UP state

\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_INTEGRATE state
\*----------------------------------------------------------------------------------------------------------------------------------------------

SM_Trans_INTEGRATE_1 ==
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>
            
SM_Trans_INTEGRATE_2 ==
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ coldstart_ack_pending = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >> 
                                                                 
                                    
                                    
SM_Trans_INTEGRATE_3 ==      
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer = 0
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                                    
                                    /\ (
                                        \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg)
                                        \/ (
                                                /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                                                /\ (
                                                        \/ best_in_msg.msg_type /= integration
                                                        \/ mem2nat(best_in_msg.membership_new) < sm_integrate_to_sync_threshold
                                                   )
                                           )
                                       )
                                       
                                    /\ SM_state' = SM_UNSYNC
                                    /\ SM_local_timer' = sm_coldstart_timeout
                                    /\ SM_local_clock' = 0
                                    /\ SM_local_integration_cycle' = 0
                                    /\ SM_local_sync_membership' = empty_membership
                                    /\ SM_local_async_membership' = empty_membership
                                    /\ sm_channel_1_out' = coldstart_message(SM_default_priority)
                                    
                                    /\ UNCHANGED <<  
                                        SM_current_priority,  
                                        SM_num_stable_cycles,
                                        SM_num_unstable_cycles,
                                        flood_receive,
                                        SM_default_priority,
                                        sm_master_id,
                                        all_Ignore_vars              
                                        >>   

                
                
SM_Trans_INTEGRATE_4 ==
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                    
                        /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                        /\ best_in_msg.msg_type = integration
                        /\ mem2nat(best_in_msg.membership_new) >= sm_integrate_to_sync_threshold    
                        
                        /\ SM_state' = SM_SYNC
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(sm_receive_int)
                        /\ SM_local_integration_cycle' = best_in_msg.integration_cycle
                        /\ SM_local_sync_membership' = best_in_msg.membership_new
                        /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> current_async[id]]
                        /\ sm_channel_1_out' = empty_message
                         
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                                             


SM_Trans_INTEGRATE_5 ==
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer > 0

            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                                    
                                    /\ (
                                        \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg)
                                        \/ (
                                                /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                                                /\ (
                                                        \/ best_in_msg.msg_type /= integration
                                                        \/ mem2nat(best_in_msg.membership_new) < sm_integrate_to_sync_threshold
                                                   )
                                           )
                                       ) 
                                       
                                    /\ SM_state' = SM_INTEGRATE
                                    /\ SM_local_timer' = decrement_timer(SM_local_timer)
                                    /\ SM_local_clock' = 0
                                    /\ SM_local_integration_cycle' = 0
                                    /\ SM_local_sync_membership' = empty_membership
                                    /\ SM_local_async_membership' = empty_membership
                                    /\ sm_channel_1_out' = empty_message
                                    
                                    /\ UNCHANGED <<  
                                        SM_current_priority, 
                                        SM_num_stable_cycles,
                                        SM_num_unstable_cycles,
                                        flood_receive,
                                        SM_default_priority,
                                        sm_master_id,
                                        all_Ignore_vars              
                                        >>                                                   
            
 
            

\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_UNSYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------

SM_Trans_UNSYNC_1 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>
           

SM_Trans_UNSYNC_2 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE

            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority} :
                        /\ wait_flood_unsync_ca(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)   
                        
                        /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
                        /\ SM_local_timer' = sm_ca_offset_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED << 
                            SM_current_priority,  
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                                            
                
                   
            
SM_Trans_UNSYNC_3 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ coldstart_pending = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED << 
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>
            
SM_Trans_UNSYNC_4 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                        \E trans_count \in {mem2nat(best_in_msg.membership_new)} :
                        
                            /\ unsync_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                            /\ best_in_msg.msg_type = integration
                            /\ trans_count >= sm_unsync_to_tentative_threshold    
                            /\ trans_count < sm_unsync_to_sync_threshold

                            /\ SM_state' = SM_TENTATIVE_SYNC
                            /\ SM_local_timer' = 0
                            /\ SM_local_clock' = inctime(sm_receive_int)
                            /\ SM_local_integration_cycle' = best_in_msg.integration_cycle
                            /\ SM_local_sync_membership' = best_in_msg.membership_new
                            /\ SM_local_async_membership' = empty_membership
                            /\ sm_channel_1_out' = empty_message
                            
                            /\ UNCHANGED <<   
                                SM_current_priority,  
                                SM_num_stable_cycles,
                                SM_num_unstable_cycles,
                                flood_receive,
                                SM_default_priority,
                                sm_master_id,
                                all_Ignore_vars              
                                >>
            
SM_Trans_UNSYNC_5 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                        \E trans_count \in {mem2nat(best_in_msg.membership_new)} :
                            /\ unsync_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)            
                            /\ best_in_msg.msg_type = integration
                            /\ trans_count >= sm_unsync_to_sync_threshold
            
                            /\ SM_state' = SM_SYNC
                            /\ SM_local_timer' = 0
                            /\ SM_local_clock' = inctime(sm_receive_int) 
                            /\ SM_local_integration_cycle' = best_in_msg.integration_cycle
                            /\ SM_local_sync_membership' = best_in_msg.membership_new
                            /\ SM_local_async_membership' = empty_membership
                            /\ sm_channel_1_out' = empty_message
                            
                            /\ UNCHANGED <<  
                                SM_current_priority,  
                                SM_num_stable_cycles,
                                SM_num_unstable_cycles,
                                flood_receive,
                                SM_default_priority,
                                sm_master_id,
                                all_Ignore_vars              
                                >>
            
SM_Trans_UNSYNC_6 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer > 0
            
            /\ coldstart_pending = FALSE \* Check if accurate******************
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                        \E trans_count \in {mem2nat(best_in_msg.membership_new)} :
                            
                            /\ (
                                    \/ unsync_ignore(ca_pending, cs_pending, best_in_msg)
                                    \/ (
                                            /\ unsync_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                                            /\ (best_in_msg.msg_type /= integration \/ (trans_count < sm_unsync_to_sync_threshold /\ trans_count < sm_unsync_to_tentative_threshold))
                                        )
                                )            
            
\*                            /\ ~ENABLED SM_Trans_UNSYNC_1
\*                            /\ ~ENABLED SM_Trans_UNSYNC_2
\*                            /\ ~ENABLED SM_Trans_UNSYNC_3
\*                            /\ ~ENABLED SM_Trans_UNSYNC_4
\*                            /\ ~ENABLED SM_Trans_UNSYNC_5
                
                            /\ SM_state' = SM_UNSYNC
                            /\ SM_local_timer' = decrement_timer(SM_local_timer)
                            /\ SM_local_clock' = 0
                            /\ SM_local_integration_cycle' = 0
                            /\ SM_local_sync_membership' = empty_membership
                            /\ SM_local_async_membership' = empty_membership
                            /\ sm_channel_1_out' = empty_message
                            
                            /\ UNCHANGED <<   
                                SM_current_priority, 
                                SM_num_stable_cycles,
                                SM_num_unstable_cycles,
                                flood_receive,
                                SM_default_priority,
                                sm_master_id,
                                all_Ignore_vars              
                                >>
       
            
SM_Trans_UNSYNC_7 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer = 0
            
            /\ coldstart_pending = FALSE \* Check if accurate******************

            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                        \E trans_count \in {mem2nat(best_in_msg.membership_new)} :
                            
                            /\ (
                                    \/ unsync_ignore(ca_pending, cs_pending, best_in_msg)
                                    \/ (
                                            /\ unsync_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)
                                            /\ (best_in_msg.msg_type /= integration \/ (trans_count < sm_unsync_to_sync_threshold /\ trans_count < sm_unsync_to_tentative_threshold))
                                        )
                                ) 
                                
                               

\*                            /\ ~ENABLED SM_Trans_UNSYNC_1
\*                            /\ ~ENABLED SM_Trans_UNSYNC_2
\*                            /\ ~ENABLED SM_Trans_UNSYNC_3
\*                            /\ ~ENABLED SM_Trans_UNSYNC_4
\*                            /\ ~ENABLED SM_Trans_UNSYNC_5
                
                
                            /\ SM_state' = SM_UNSYNC
                            /\ SM_local_timer' = sm_coldstart_timeout
                            /\ SM_local_clock' = 0
                            /\ SM_local_integration_cycle' = 0
                            /\ SM_local_sync_membership' = empty_membership
                            /\ SM_local_async_membership' = empty_membership
                            /\ sm_channel_1_out' = coldstart_message(SM_default_priority)
                            
                            /\ UNCHANGED <<   
                                SM_current_priority, 
                                SM_num_stable_cycles,
                                SM_num_unstable_cycles,
                                flood_receive,
                                SM_default_priority,
                                sm_master_id,
                                all_Ignore_vars              
                                >>
                
                
                
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_FLOOD state
\*----------------------------------------------------------------------------------------------------------------------------------------------


SM_Trans_FLOOD_1 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP  
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0          

            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>     
                
SM_Trans_FLOOD_2 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ coldstart_pending = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE 
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>      
            
SM_Trans_FLOOD_3 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = FALSE
            /\ SM_local_timer > 0
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ (
                                \/ wait_flood_unsync_cs(cs_pending) = FALSE
                                \/ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            )            
            
                        /\ SM_state' = SM_FLOOD
                        /\ SM_local_timer' = SM_local_timer - 1
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            SM_default_priority,
                            sm_master_id,
                            flood_receive,
                            all_Ignore_vars              
                            >> 
            
SM_Trans_FLOOD_4 ==          
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = FALSE
            /\ SM_local_timer = 0  
             
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ (
                                \/ wait_flood_unsync_cs(cs_pending) = FALSE
                                \/ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            ) 

                        /\ SM_state' = SM_FLOOD
                        /\ SM_local_timer' = 1
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = coldstart_ack_message(SM_default_priority)
                        /\ flood_receive' = TRUE
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>             
            
SM_Trans_FLOOD_5 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer = 0  

            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority} :
                        /\ wait_flood_unsync_ca(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)              

                        /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
                        /\ SM_local_timer' = sm_ca_offset_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        /\ flood_receive' = FALSE
                        
                        /\ UNCHANGED <<  
                            SM_current_priority,  
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>             
            
SM_Trans_FLOOD_6 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer = 0 
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE                        
            
                        /\ SM_state' = SM_UNSYNC
                        /\ SM_local_timer' = sm_coldstart_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        /\ flood_receive' = FALSE  
                        
                        /\ UNCHANGED <<  
                            SM_current_priority,  
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                


SM_Trans_FLOOD_7 == 
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer > 0 
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ (
                                \/ wait_flood_unsync_cs(cs_pending) = FALSE
                                \/ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            )            
            
                        /\ SM_state' = SM_FLOOD
                        /\ SM_local_timer' = SM_local_timer - 1
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<   
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>             
       
       
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_WAIT_4_CYCLE_START_CS state
\*----------------------------------------------------------------------------------------------------------------------------------------------
                

SM_Trans_WAIT_4_CYCLE_START_CS_1 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >> 


SM_Trans_WAIT_4_CYCLE_START_CS_2 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            /\ coldstart_pending = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>             
            
     
            
SM_Trans_WAIT_4_CYCLE_START_CS_5 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE 
            /\ SM_local_timer = 0
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE             
            
                        /\ SM_state' = SM_TENTATIVE_SYNC
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = [
                                                    priority |-> SM_default_priority,
                                                    msg_type |-> integration,
                                                    integration_cycle |-> 0,
                                                    membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                               ]
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>           
                
                
SM_Trans_WAIT_4_CYCLE_START_CS_3 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority} :
                        /\ wait_flood_unsync_ca(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)  
            
                        /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
                        /\ SM_local_timer' = sm_ca_offset_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<   
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                  

SM_Trans_WAIT_4_CYCLE_START_CS_4 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer > 0
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ wait_flood_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE              

            \*            /\ ~ENABLED SM_Trans_WAIT_4_CYCLE_START_CS_1
            \*            /\ ~ENABLED SM_Trans_WAIT_4_CYCLE_START_CS_2
            \*            /\ ~ENABLED SM_Trans_WAIT_4_CYCLE_START_CS_5
                        
                        /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
                        /\ SM_local_timer' = SM_local_timer - 1
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<   
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>       
                
                   
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_TENTATIVE_SYNC state
\*---------------------------------------------------------------------------------------------------------------------------------------------

SM_Trans_TENTATIVE_SYNC_1 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = TRUE   
  
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>   
            
            
SM_Trans_TENTATIVE_SYNC_2 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE            
            /\ coldstart_ack_pending = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message 
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                     
      
            
SM_Trans_TENTATIVE_SYNC_3 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE 
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending}:            
                        /\ cs_ignore_states_cs(ca_pending, cs_pending)         
            
                        /\ SM_state' = SM_FLOOD
                        /\ SM_local_timer' = sm_cs_offset_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message 
                        
                        /\ UNCHANGED <<   
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>             
            
 
SM_Trans_TENTATIVE_SYNC_4 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE 
            /\ inctime(SM_local_clock) = sm_dispatch_int
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority}:
                        /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)            
            
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ SM_local_integration_cycle' = inc_integration_cycle(SM_local_integration_cycle)
                        
                        \* ********
                        /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
                        /\ sm_channel_1_out' = [
                                                    priority |-> SM_default_priority,
                                                    msg_type |-> integration,
                                                    integration_cycle |-> inc_integration_cycle(SM_local_integration_cycle),
                                                    membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                               ]
                                           
                        /\ UNCHANGED <<  
                            SM_state, 
                            SM_current_priority,  
                            SM_num_stable_cycles,
                            SM_local_sync_membership,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                                
                           
                           
SM_Trans_TENTATIVE_SYNC_5 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE 
            /\ SM_local_clock = sm_receive_int              
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :
                        /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) 
                        
                        /\ \E next_membership \in { 
                            IF best_in_msg.msg_type = integration 
                            THEN max_message(SM_integration_priority).membership_new 
                            ELSE empty_membership
                            } :
                            \E next_membership_count \in {mem2nat(next_membership)} :
                                /\ SM_local_clock' = inctime(SM_local_clock)
                                /\ SM_local_sync_membership' = next_membership
                                /\ SM_local_timer' = IF next_membership_count >= sm_tentative_to_sync_threshold 
                                                         THEN 0 
                                                         ELSE sm_restart_timeout
                                /\ SM_state' = IF next_membership_count >= sm_tentative_to_sync_threshold
                                                    THEN SM_SYNC 
                                                    ELSE SM_UNSYNC  
                                /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
                                /\ sm_channel_1_out' = empty_message
                                
                                /\ UNCHANGED <<  
                                    SM_current_priority, 
                                    SM_local_integration_cycle,
                                    SM_num_stable_cycles,
                                    SM_num_unstable_cycles,
                                    flood_receive,
                                    SM_default_priority,
                                    sm_master_id,
                                    all_Ignore_vars              
                                    >>                   
            
            
SM_Trans_TENTATIVE_SYNC_6 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE   
            /\ inctime(SM_local_clock) /= sm_dispatch_int
            /\ SM_local_clock /= sm_receive_int
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message} :            
                        /\ (
                                \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg)
                                \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) 
                           )
                        
                        /\ SM_state' = SM_TENTATIVE_SYNC
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<   
                            SM_current_priority,  
                            SM_num_stable_cycles,
                            SM_local_sync_membership,
                            SM_local_integration_cycle,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>             
      
      
      
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_SYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
  
SM_Trans_SYNC_1 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = TRUE          
      
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0   
        
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>          
      
      
SM_Trans_SYNC_2 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ coldstart_ack_pending = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>              
        
        
SM_Trans_SYNC_3 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending}:            
                        /\ cs_ignore_states_cs(ca_pending, cs_pending) 
            
                        /\ SM_state' = SM_FLOOD
                        /\ SM_local_timer' = sm_cs_offset_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        /\ SM_num_stable_cycles' = 0
                        /\ SM_num_unstable_cycles' = 0  
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>              
        
        
SM_Trans_SYNC_4 ==   
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    max_int_pri \in {max_message(SM_integration_priority).membership_new}:
                        /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)              

                        /\ best_in_msg.msg_type = integration
                        /\ mem2nat(max_int_pri) >= sm_sync_to_sync_threshold 
          
                        /\ SM_state' = IF SM_num_stable_cycles >= num_stable_cycles THEN SM_STABLE ELSE SM_SYNC
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ SM_local_sync_membership' = max_int_pri
                        /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
                        /\ sm_channel_1_out' = empty_message
                        /\ SM_num_stable_cycles' = IF SM_num_stable_cycles=max_integration_cycle THEN 0 ELSE SM_num_stable_cycles+1
                        /\ SM_num_unstable_cycles' = IF SM_state' = SM_STABLE THEN 0 ELSE SM_num_unstable_cycles
                     
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            flood_receive,
                            SM_default_priority,
                            SM_local_integration_cycle,
                            sm_master_id,
                            all_Ignore_vars              
                            >>           
         
      
SM_Trans_SYNC_5 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int

            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    max_int_pri \in {max_message(SM_integration_priority).membership_new}:
                        \E max_int_pri_count \in {mem2nat(max_int_pri)} :
                            /\ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri)        
                            /\ best_in_msg.msg_type = integration
                            /\ max_int_pri_count < sm_sync_to_sync_threshold
                            /\ max_int_pri_count > 0
                            /\ SM_num_unstable_cycles = num_unstable_cycles
                            
                            /\ SM_state' = SM_UNSYNC
                            /\ SM_local_timer' = sm_restart_timeout
                            /\ SM_local_clock' = 0
                            /\ SM_local_integration_cycle' = 0
                            /\ sm_channel_1_out' = empty_message
                            /\ SM_num_stable_cycles' = 0
                            /\ SM_num_unstable_cycles' = 0  
                            
                            /\ UNCHANGED <<  
                                SM_current_priority, 
                                flood_receive,
                                SM_default_priority,
                                SM_local_sync_membership,
                                SM_local_async_membership,
                                sm_master_id,
                                all_Ignore_vars              
                                >>                
        
        
SM_Trans_SYNC_6 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles = num_unstable_cycles
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    max_int_pri \in {max_message(SM_integration_priority).membership_new}:
                        \E max_int_pri_count \in {mem2nat(max_int_pri)} :
                        
                            /\ (
                                    \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) = TRUE
                                    \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) /\ (max_int_pri_count = 0 \/ best_in_msg.msg_type /= integration)
                                )
            
                            /\ SM_state' = SM_INTEGRATE
                            /\ SM_local_timer' = sm_restart_timeout
                            /\ SM_local_clock' = 0
                            /\ SM_local_integration_cycle' = 0
                            /\ sm_channel_1_out' = empty_message
                            /\ SM_num_stable_cycles' = 0
                            /\ SM_num_unstable_cycles' = 0
                            
                            /\ UNCHANGED <<  
                                SM_current_priority,  
                                flood_receive,
                                SM_default_priority,
                                SM_local_sync_membership,
                                SM_local_async_membership,                
                                sm_master_id,
                                all_Ignore_vars              
                                >>              
        
        
SM_Trans_SYNC_7 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles < num_unstable_cycles
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    max_int_pri \in {max_message(SM_integration_priority).membership_new}:
                        \E max_int_pri_count \in {mem2nat(max_int_pri)} :
                        
                            /\ (
                                    \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) = TRUE
                                    \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) /\ (max_int_pri_count < sm_sync_to_sync_threshold \/ best_in_msg.msg_type /= integration)
                                )            
            
                            /\ SM_state' = SM_SYNC
                            /\ SM_local_timer' = 0
                            /\ SM_local_clock' = inctime(SM_local_clock)
                            /\ sm_channel_1_out' = empty_message
                            /\ SM_num_unstable_cycles' = IF SM_num_unstable_cycles=max_integration_cycle THEN 0 ELSE SM_num_unstable_cycles+1
                
                            /\ UNCHANGED <<   
                                SM_current_priority, 
                                SM_num_stable_cycles,
                                flood_receive,
                                SM_default_priority,
                                SM_local_integration_cycle,
                                SM_local_sync_membership,
                                SM_local_async_membership,                
                                sm_master_id,
                                all_Ignore_vars              
                                >> 


SM_Trans_SYNC_8 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    local_async_count \in {mem2nat(SM_local_async_membership)}:
                        /\ (
                                \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) = TRUE
                                \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            )
                        /\ local_async_count < sm_sync_to_unsync_threshold_async
                        /\ local_async_count < mem2nat(SM_local_sync_membership)

                        /\ SM_state' = SM_SYNC
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ SM_local_integration_cycle' = inc_integration_cycle(SM_local_integration_cycle)
                        /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
                        /\ sm_channel_1_out' = [
                                                        priority |-> SM_default_priority,
                                                        msg_type |-> integration,
                                                        integration_cycle |-> inc_integration_cycle(SM_local_integration_cycle),
                                                        membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                               ]   
                                               
                        /\ UNCHANGED <<   
                            SM_current_priority, 
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            SM_local_sync_membership,
                            SM_local_timer,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                                                           


SM_Trans_SYNC_9 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ inctime(SM_local_clock) = sm_dispatch_int
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message},
                    local_async_count \in {mem2nat(SM_local_async_membership)}:
                        /\ (
                                \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) = TRUE
                                \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            )  
                        /\ (local_async_count >= sm_sync_to_unsync_threshold_async \/ local_async_count >= mem2nat(SM_local_sync_membership))

                        /\ SM_state' = SM_UNSYNC
                        /\ SM_local_timer' = sm_listen_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ sm_channel_1_out' = empty_message
                        /\ SM_num_stable_cycles' = 0
                        /\ SM_num_unstable_cycles' = 0
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_local_async_membership,
                            SM_local_sync_membership,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                 
            
        
SM_Trans_SYNC_10 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ (inctime(SM_local_clock) /= sm_dispatch_int) /\ (SM_local_clock /= sm_receive_int)
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message}:
                        /\ (
                                \/ cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) = TRUE
                                \/ cs_ignore_states_in(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri) = TRUE
                            )           

                        /\ SM_state' = SM_SYNC
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
                        /\ sm_channel_1_out' = empty_message
                        
                        /\ UNCHANGED <<  
                            SM_current_priority,  
                            SM_local_integration_cycle,
                            SM_local_sync_membership,
                            SM_num_stable_cycles,
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                     
            
       
   
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* SM_STABLE state
\*----------------------------------------------------------------------------------------------------------------------------------------------

   
SM_Trans_STABLE_1 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = TRUE
            
            /\ SM_state' = SM_POWER_UP
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_channel_1_out' = empty_message
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                  
            
        
SM_Trans_STABLE_2 ==     
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime(SM_local_clock) = sm_dispatch_int
            /\ mem2nat(SM_local_async_membership) < sm_stable_to_unsync_threshold_async
            /\ mem2nat(SM_local_async_membership) < mem2nat(SM_local_sync_membership)
       
            /\ SM_state' = SM_STABLE
            /\ SM_local_clock' = inctime(SM_local_clock)
            /\ SM_local_integration_cycle' = inc_integration_cycle(SM_local_integration_cycle)
            /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
            /\ SM_num_stable_cycles' = 0                    
            /\ sm_channel_1_out' = [
                                            priority |-> SM_default_priority,
                                            msg_type |-> integration,
                                            integration_cycle |-> inc_integration_cycle(SM_local_integration_cycle),
                                            membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                   ]  
                                   
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_sync_membership,
                SM_local_timer,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                                        
                                   
                               
SM_Trans_STABLE_3 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime(SM_local_clock) = sm_dispatch_int
            /\ (mem2nat(SM_local_async_membership) >= sm_stable_to_unsync_threshold_async \/
                    mem2nat(SM_local_async_membership) >= mem2nat(SM_local_sync_membership))
                    
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = sm_listen_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_num_stable_cycles' = 0
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_local_async_membership,
                SM_local_sync_membership,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                 
            
        
SM_Trans_STABLE_4 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime(SM_local_clock) /= sm_dispatch_int
            /\ SM_local_clock /= sm_receive_int
            
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime(SM_local_clock)
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ SM_num_stable_cycles' = 0
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_state,
                SM_local_integration_cycle,
                SM_local_sync_membership,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                 
            
            
        
SM_Trans_STABLE_5 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ best_in_message.msg_type = integration
            /\ mem2nat(max_message(SM_integration_priority).membership_new) >= sm_stable_to_sync_threshold
            
            /\ SM_state' = SM_STABLE
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime(SM_local_clock)
            /\ SM_local_sync_membership' = max_message(SM_integration_priority).membership_new
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_channel_1_out' = empty_message
            /\ SM_num_stable_cycles' = 0       
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_integration_cycle,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                 
            
        
SM_Trans_STABLE_6 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles = num_unstable_cycles
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message}:
                        /\ (mem2nat(max_message(SM_integration_priority).membership_new) < sm_stable_to_sync_threshold \/
                                best_in_msg.msg_type /= integration \/ 
                                cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) \/
                                (ca_pending /\ SM_ca_pri > SM_int_pri))
                                          
                        /\ SM_state' = SM_INTEGRATE
                        /\ SM_local_timer' = sm_listen_timeout
                        /\ SM_local_clock' = 0
                        /\ SM_local_integration_cycle' = 0
                        /\ SM_local_sync_membership' = empty_membership
                        /\ SM_local_async_membership' = empty_membership
                        /\ sm_channel_1_out' = empty_message
                        /\ SM_num_stable_cycles' = 0
                        
                        /\ UNCHANGED <<  
                            SM_current_priority, 
                            SM_num_unstable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                 
        
        
        
SM_Trans_STABLE_7 ==       
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles < num_unstable_cycles
            
            
            /\ \E   ca_pending \in {coldstart_ack_pending},
                    cs_pending \in {coldstart_pending},
                    SM_int_pri \in {SM_integration_priority},
                    SM_ca_pri \in {SM_coldstart_ack_priority},
                    SM_cs_pri \in {SM_coldstart_priority},
                    best_in_msg \in {best_in_message}:
                        /\ (mem2nat(max_message(SM_integration_priority).membership_new) < sm_stable_to_sync_threshold \/
                                best_in_msg.msg_type /= integration \/ 
                                cs_ignore_states_ignore(ca_pending, cs_pending, SM_int_pri, SM_ca_pri, SM_cs_pri, best_in_msg) \/
                                (ca_pending /\ SM_ca_pri > SM_int_pri))            
           
                        /\ SM_state' = SM_STABLE
                        /\ SM_local_timer' = 0
                        /\ SM_local_clock' = inctime(SM_local_clock)
                        /\ sm_channel_1_out' = empty_message
                        /\ SM_num_unstable_cycles' = IF SM_num_unstable_cycles=max_integration_cycle THEN 0 ELSE SM_num_unstable_cycles+1
                        
                        /\ UNCHANGED <<   
                            SM_current_priority,  
                            SM_local_integration_cycle,
                            SM_local_async_membership,
                            SM_local_sync_membership,
                            SM_num_stable_cycles,
                            flood_receive,
                            SM_default_priority,
                            sm_master_id,
                            all_Ignore_vars              
                            >>                 
           
       
SM_Trans_ELSE ==
            /\ SM_state' = SM_state
            /\ sm_channel_1_out' = empty_message
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_local_clock,
                SM_local_integration_cycle,
                SM_local_async_membership,
                SM_local_sync_membership,
                SM_local_timer,
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_Ignore_vars              
                >>                 
            

\* -----

SM_Next_State == 
            /\ (
\*                \/ SM_Trans_POWER_UP_1
\*                \/ SM_Trans_POWER_UP_2
                \/ SM_Trans_POWER_UP_3
\*                \/ SM_Trans_POWER_UP_4
\*                \/ SM_Trans_POWER_UP_5
\*                \/ SM_Trans_POWER_UP_6
\*                \/ SM_Trans_POWER_UP_7
\*                \/ SM_Trans_POWER_UP_8
\*                \/ SM_Trans_POWER_UP_9
                \/ SM_Trans_INTEGRATE_1
                \/ SM_Trans_INTEGRATE_2
                \/ SM_Trans_INTEGRATE_3
                \/ SM_Trans_INTEGRATE_4
                \/ SM_Trans_INTEGRATE_5
                \/ SM_Trans_UNSYNC_1
                \/ SM_Trans_UNSYNC_2
                \/ SM_Trans_UNSYNC_3
                \/ SM_Trans_UNSYNC_4
                \/ SM_Trans_UNSYNC_5
                \/ SM_Trans_UNSYNC_6
                \/ SM_Trans_UNSYNC_7
                \/ SM_Trans_FLOOD_1
                \/ SM_Trans_FLOOD_2
                \/ SM_Trans_FLOOD_3
                \/ SM_Trans_FLOOD_4
                \/ SM_Trans_FLOOD_5
                \/ SM_Trans_FLOOD_6
                \/ SM_Trans_FLOOD_7
                \/ SM_Trans_WAIT_4_CYCLE_START_CS_1
                \/ SM_Trans_WAIT_4_CYCLE_START_CS_2
                \/ SM_Trans_WAIT_4_CYCLE_START_CS_3
                \/ SM_Trans_WAIT_4_CYCLE_START_CS_4
                \/ SM_Trans_WAIT_4_CYCLE_START_CS_5
                \/ SM_Trans_TENTATIVE_SYNC_1
                \/ SM_Trans_TENTATIVE_SYNC_2
                \/ SM_Trans_TENTATIVE_SYNC_3
                \/ SM_Trans_TENTATIVE_SYNC_4
                \/ SM_Trans_TENTATIVE_SYNC_5
                \/ SM_Trans_TENTATIVE_SYNC_6
                \/ SM_Trans_SYNC_1
                \/ SM_Trans_SYNC_2
                \/ SM_Trans_SYNC_3
                \/ SM_Trans_SYNC_4
                \/ SM_Trans_SYNC_5
                \/ SM_Trans_SYNC_6
                \/ SM_Trans_SYNC_7
                \/ SM_Trans_SYNC_8
                \/ SM_Trans_SYNC_9
                \/ SM_Trans_SYNC_10
                \/ SM_Trans_STABLE_1
                \/ SM_Trans_STABLE_2
                \/ SM_Trans_STABLE_3
                \/ SM_Trans_STABLE_4
                \/ SM_Trans_STABLE_5
                \/ SM_Trans_STABLE_6
                \/ SM_Trans_STABLE_7
\*                \/ SM_Trans_ELSE
                )
\*            /\ SM_Priority_Next
                /\ SM_priority_timer' = sm_priority_timeout \*****TEMPORARY TEST
                
                
\*                /\ In_Pri_Update_Next
                /\ UNCHANGED <<SM_coldstart_priority, SM_coldstart_ack_priority, SM_integration_priority>>





=============================================================================
\* Modification History
\* Last modified Wed May 27 07:17:47 MDT 2026 by chase
\* Created Wed Mar 25 20:53:10 MDT 2026 by chase