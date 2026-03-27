------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, Utility





TYPE_SM_messages_out == [TYPE_SM_ids -> [TYPE_CM_ids -> TYPE_message]]
TYPE_CM_messages_out == [TYPE_CM_ids -> [TYPE_SM_ids -> [TYPE_transparent_messages -> TYPE_message]]]

       
        
        
CONSTANT cm_poweron_timeout   
    
     
       
    
    
VARIABLES SM_1_messages_out, CM_2_messages_out, SM_1_messages_in, CM_2_messages_in  
VARIABLES SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1 





\* SM Constants
CONSTANTS start_SM_INTEGRATE, start_SM_UNSYNC, start_SM_FLOOD, start_SM_WAIT_4_CYCLE_START_CS, start_SM_TENTATIVE_SYNC, start_SM_SYNC, start_SM_STABLE 
CONSTANTS SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE
CONSTANT sm_integrate_to_sync_threshold
CONSTANT sm_unsync_to_sync_threshold
CONSTANT sm_tentative_to_sync_threshold
CONSTANT sm_sync_to_unsync_threshold_async
CONSTANT sm_sync_to_sync_threshold
CONSTANT sm_stable_to_unsync_threshold_async
CONSTANT sm_stable_to_sync_threshold 
CONSTANT sm_cs_offset_timeout 
CONSTANT sm_ca_offset_timeout 
CONSTANT num_stable_cycles
CONSTANT num_unstable_cycles 
CONSTANT sm_poweron_timeout
CONSTANT sm_sleep_timeout

\* CM Constants
CONSTANTS CM_POWER_UP, CM_INTEGRATE, CM_UNSYNC, CM_TENTATIVE_SYNC, CM_SYNC


VARIABLES CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle



SM_1 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 1, 
        SM_default_priority <- 1,
        sm_message_in <- SM_1_messages_in, 
        sm_message_out <- SM_1_messages_out,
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
        all_CM_vars <- <<CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle>>
 
    

 \* -----------------------------------------------------------------  



CM_2 == INSTANCE CM WITH 
        cm_master_id <- 2, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_2_messages_in, 
        cm_message_out <- CM_2_messages_out,
        CM_local_sync_membership <- CM_2_local_sync_membership,
        CM_local_async_membership <- CM_2_local_async_membership,
        CM_local_timer <- CM_2_local_timer,
        CM_local_clock <- CM_2_local_clock,
        CM_state <- CM_2_state,
        CM_local_integration_cycle <- CM_2_local_integration_cycle,
        all_SM_vars <- <<SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>





\* --------------------------------------------------------------------------

        
Top_Init ==
        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]

        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]

        /\ SM_1!SM_Init
        /\ CM_2!CM_Init

          
   
           
\* ACTUAL CONNECTIONS ARE SPECIFIED HERE*******************************     
Top_Next == 
        \* SM1 CONNECTIONS
        /\ CM_2_messages_in' = <<SM_1_messages_out[2], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_1_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[1][z]
                ]]
                
        /\  (
                \/ SM_1!SM_Next_State
                \/ CM_2!CM_Next_State
            )    
              
        
            
            


\* Part of SM Init:
\* /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
\* message_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM

\* Part of CM Init: 
\* /\ cm_message_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\* message_in: ARRAY TYPE_SM_ids OF TYPE_message, % Incoming messages from SMs


\* ------------------------------------------------------------------------------

\* So link SM to CM
\* /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
\* message_in: ARRAY TYPE_SM_ids OF TYPE_message, % Incoming messages from SMs


\* Link CM to SM
\* /\ cm_message_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\* message_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM



\*
\*INPUT
\*
\*CM_messages_out: ARRAY TYPE_CM_ids OF ARRAY TYPE_SM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM
\*SM_messages_out: ARRAY TYPE_SM_ids OF ARRAY TYPE_CM_ids OF TYPE_message % Incoming messages from SM
\*
\*OUTPUT
\*
\*SM_messages_in: ARRAY TYPE_SM_ids OF ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Outgoing messages to SM
\*CM_messages_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_SM_ids OF TYPE_message % Outgoing messages to CM




=============================================================================
\* Modification History
\* Last modified Fri Mar 27 02:59:23 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase



