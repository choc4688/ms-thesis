------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, Utility





TYPE_SM_messages_out == [TYPE_SM_ids -> [TYPE_CM_ids -> TYPE_message]]
TYPE_CM_messages_out == [TYPE_CM_ids -> [TYPE_SM_ids -> [TYPE_transparent_messages -> TYPE_message]]]

       
        
        
CONSTANT cm_poweron_timeout   
    
     
       
    
    
VARIABLES SM_1_messages_out, CM_2_messages_out, SM_1_messages_in, CM_2_messages_in  
VARIABLES SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1 


VARIABLES SM_2_messages_in, SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2 
VARIABLES SM_3_messages_in, SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3
VARIABLES SM_4_messages_in, SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4
VARIABLES SM_5_messages_in, SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5
VARIABLES SM_6_messages_in, SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6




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



VARIABLES CM_1_messages_in, CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle
VARIABLES CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle
VARIABLES CM_3_messages_in, CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle
VARIABLES CM_4_messages_in, CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle
VARIABLES CM_5_messages_in, CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle
VARIABLES CM_6_messages_in, CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle


allVars == <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>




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
        all_CM_vars <- <<
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>> 
 
SM_2 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 2, 
        SM_default_priority <- 1,
        sm_message_in <- SM_2_messages_in, 
        sm_message_out <- SM_2_messages_out,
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
        all_CM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>    

SM_3 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 3, 
        SM_default_priority <- 1,
        sm_message_in <- SM_3_messages_in, 
        sm_message_out <- SM_3_messages_out,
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
        all_CM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

SM_4 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 4, 
        SM_default_priority <- 1,
        sm_message_in <- SM_4_messages_in, 
        sm_message_out <- SM_4_messages_out,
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
        all_CM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

SM_5 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 5, 
        SM_default_priority <- 1,
        sm_message_in <- SM_5_messages_in, 
        sm_message_out <- SM_5_messages_out,
        SM_current_priority <- SM_5_current_priority,
        SM_state <- SM_5_state,
        SM_local_clock <- SM_5_local_clock,
        SM_local_integration_cycle <- SM_5_local_integration_cycle,
        SM_local_async_membership <- SM_5_local_async_membership,
        SM_local_sync_membership <- SM_5_local_sync_membership,
        SM_local_timer <- SM_5_local_timer,
        SM_num_stable_cycles <- SM_5_num_stable_cycles,
        SM_num_unstable_cycles <- SM_5_num_unstable_cycles,
        flood_receive <- flood_receive_5,
        SM_priority_timer <- SM_5_priority_timer,
        all_CM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

SM_6 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 6, 
        SM_default_priority <- 1,
        sm_message_in <- SM_6_messages_in, 
        sm_message_out <- SM_6_messages_out,
        SM_current_priority <- SM_6_current_priority,
        SM_state <- SM_6_state,
        SM_local_clock <- SM_6_local_clock,
        SM_local_integration_cycle <- SM_6_local_integration_cycle,
        SM_local_async_membership <- SM_6_local_async_membership,
        SM_local_sync_membership <- SM_6_local_sync_membership,
        SM_local_timer <- SM_6_local_timer,
        SM_num_stable_cycles <- SM_6_num_stable_cycles,
        SM_num_unstable_cycles <- SM_6_num_unstable_cycles,
        flood_receive <- flood_receive_6,
        SM_priority_timer <- SM_6_priority_timer,
        all_CM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

    

 \* -----------------------------------------------------------------  

CM_1 == INSTANCE CM WITH 
        cm_master_id <- 1, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_1_messages_in, 
        cm_message_out <- CM_1_messages_out,
        CM_local_sync_membership <- CM_1_local_sync_membership,
        CM_local_async_membership <- CM_1_local_async_membership,
        CM_local_timer <- CM_1_local_timer,
        CM_local_clock <- CM_1_local_clock,
        CM_state <- CM_1_state,
        CM_local_integration_cycle <- CM_1_local_integration_cycle,
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>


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
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

CM_3 == INSTANCE CM WITH 
        cm_master_id <- 3, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_3_messages_in, 
        cm_message_out <- CM_3_messages_out,
        CM_local_sync_membership <- CM_3_local_sync_membership,
        CM_local_async_membership <- CM_3_local_async_membership,
        CM_local_timer <- CM_3_local_timer,
        CM_local_clock <- CM_3_local_clock,
        CM_state <- CM_3_state,
        CM_local_integration_cycle <- CM_3_local_integration_cycle,
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

CM_4 == INSTANCE CM WITH 
        cm_master_id <- 4, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_4_messages_in, 
        cm_message_out <- CM_4_messages_out,
        CM_local_sync_membership <- CM_4_local_sync_membership,
        CM_local_async_membership <- CM_4_local_async_membership,
        CM_local_timer <- CM_4_local_timer,
        CM_local_clock <- CM_4_local_clock,
        CM_state <- CM_4_state,
        CM_local_integration_cycle <- CM_4_local_integration_cycle,
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

CM_5 == INSTANCE CM WITH 
        cm_master_id <- 5, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_5_messages_in, 
        cm_message_out <- CM_5_messages_out,
        CM_local_sync_membership <- CM_5_local_sync_membership,
        CM_local_async_membership <- CM_5_local_async_membership,
        CM_local_timer <- CM_5_local_timer,
        CM_local_clock <- CM_5_local_clock,
        CM_state <- CM_5_state,
        CM_local_integration_cycle <- CM_5_local_integration_cycle,
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_6_messages_out, CM_6_local_sync_membership, CM_6_local_async_membership, CM_6_local_timer, CM_6_local_clock, CM_6_state, CM_6_local_integration_cycle
>>

CM_6 == INSTANCE CM WITH 
        cm_master_id <- 6, 
        cm_my_priority <- 1, \**************
        cm_message_in <- CM_6_messages_in, 
        cm_message_out <- CM_6_messages_out,
        CM_local_sync_membership <- CM_6_local_sync_membership,
        CM_local_async_membership <- CM_6_local_async_membership,
        CM_local_timer <- CM_6_local_timer,
        CM_local_clock <- CM_6_local_clock,
        CM_state <- CM_6_state,
        CM_local_integration_cycle <- CM_6_local_integration_cycle,
        all_SM_vars <- <<
SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1,
SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2,
SM_3_messages_out, SM_3_current_priority, SM_3_priority_timer, SM_3_state, SM_3_local_clock, SM_3_local_integration_cycle, SM_3_local_async_membership, SM_3_local_sync_membership, SM_3_local_timer, SM_3_num_stable_cycles, SM_3_num_unstable_cycles, flood_receive_3,
SM_4_messages_out, SM_4_current_priority, SM_4_priority_timer, SM_4_state, SM_4_local_clock, SM_4_local_integration_cycle, SM_4_local_async_membership, SM_4_local_sync_membership, SM_4_local_timer, SM_4_num_stable_cycles, SM_4_num_unstable_cycles, flood_receive_4,
SM_5_messages_out, SM_5_current_priority, SM_5_priority_timer, SM_5_state, SM_5_local_clock, SM_5_local_integration_cycle, SM_5_local_async_membership, SM_5_local_sync_membership, SM_5_local_timer, SM_5_num_stable_cycles, SM_5_num_unstable_cycles, flood_receive_5,
SM_6_messages_out, SM_6_current_priority, SM_6_priority_timer, SM_6_state, SM_6_local_clock, SM_6_local_integration_cycle, SM_6_local_async_membership, SM_6_local_sync_membership, SM_6_local_timer, SM_6_num_stable_cycles, SM_6_num_unstable_cycles, flood_receive_6,

CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle,
CM_2_messages_out, CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle,
CM_3_messages_out, CM_3_local_sync_membership, CM_3_local_async_membership, CM_3_local_timer, CM_3_local_clock, CM_3_state, CM_3_local_integration_cycle,
CM_4_messages_out, CM_4_local_sync_membership, CM_4_local_async_membership, CM_4_local_timer, CM_4_local_clock, CM_4_state, CM_4_local_integration_cycle,
CM_5_messages_out, CM_5_local_sync_membership, CM_5_local_async_membership, CM_5_local_timer, CM_5_local_clock, CM_5_state, CM_5_local_integration_cycle
>>


\* --------------------------------------------------------------------------

        
Top_Init ==
        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_1_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_1_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
        
        /\ SM_2_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_2_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
        
        /\ SM_3_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_3_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_3_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_3_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]        
        
        /\ SM_4_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_4_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_4_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_4_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]        
        
        /\ SM_5_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_5_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_5_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_5_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
        
        /\ SM_6_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_6_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        /\ CM_6_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ CM_6_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]                

        
        /\ SM_1!SM_Init
        /\ CM_1!CM_Init
        /\ SM_2!SM_Init
        /\ CM_2!CM_Init
        /\ SM_3!SM_Init
        /\ CM_3!CM_Init
        /\ SM_4!SM_Init
        /\ CM_4!CM_Init
        /\ SM_5!SM_Init
        /\ CM_5!CM_Init
        /\ SM_6!SM_Init
        /\ CM_6!CM_Init
          
   
           
\* ACTUAL CONNECTIONS ARE SPECIFIED HERE*******************************     
Top_Next == 
        \* SM1 CONNECTIONS
        /\ CM_1_messages_in' = <<SM_1_messages_out[1], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_1_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_1_messages_out[1][z]
                ]]
           
        /\ CM_3_messages_in' = <<SM_1_messages_out[3], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_1_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_3_messages_out[1][z]
                ]] 
                
        /\ CM_5_messages_in' = <<SM_1_messages_out[5], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_1_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_5_messages_out[1][z]
                ]]   
                
        \* SM2 CONNECTIONS              
        /\ CM_1_messages_in' = <<SM_2_messages_out[1], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_2_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_1_messages_out[2][z]
                ]]
           
        /\ CM_3_messages_in' = <<SM_2_messages_out[3], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_2_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_3_messages_out[2][z]
                ]] 
                
        /\ CM_5_messages_in' = <<SM_2_messages_out[5], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_2_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_5_messages_out[2][z]
                ]] 
                
        \* SM3 CONNECTIONS
        /\ CM_1_messages_in' = <<SM_3_messages_out[1], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_3_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_1_messages_out[3][z]
                ]]
           
        /\ CM_3_messages_in' = <<SM_1_messages_out[3], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_3_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_3_messages_out[3][z]
                ]] 
                
        /\ CM_5_messages_in' = <<SM_3_messages_out[5], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_3_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_5_messages_out[3][z]
                ]]  
                
        \* SM4 CONNECTIONS
        /\ CM_2_messages_in' = <<SM_4_messages_out[2], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_4_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[4][z]
                ]]
           
        /\ CM_4_messages_in' = <<SM_4_messages_out[4], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_4_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_4_messages_out[4][z]
                ]] 
                
        /\ CM_6_messages_in' = <<SM_4_messages_out[6], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_4_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_6_messages_out[4][z]
                ]] 
                
        \* SM5 CONNECTIONS
        /\ CM_2_messages_in' = <<SM_5_messages_out[2], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_5_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[5][z]
                ]]
           
        /\ CM_4_messages_in' = <<SM_5_messages_out[4], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_5_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_4_messages_out[5][z]
                ]] 
                
        /\ CM_6_messages_in' = <<SM_5_messages_out[6], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_5_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_6_messages_out[5][z]
                ]]   
                
        \* SM6 CONNECTIONS
        /\ CM_2_messages_in' = <<SM_6_messages_out[2], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_6_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[6][z]
                ]]
           
        /\ CM_4_messages_in' = <<SM_6_messages_out[4], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_6_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_4_messages_out[6][z]
                ]] 
                
        /\ CM_6_messages_in' = <<SM_6_messages_out[6], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_6_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_6_messages_out[6][z]
                ]]         
           
           
           
                
        /\  (
                \/ SM_1!SM_Next_State
                \/ CM_1!CM_Next_State
                \/ SM_2!SM_Next_State
                \/ CM_2!CM_Next_State
                \/ SM_3!SM_Next_State
                \/ CM_3!CM_Next_State
                \/ SM_4!SM_Next_State
                \/ CM_4!CM_Next_State
                \/ SM_5!SM_Next_State
                \/ CM_5!CM_Next_State
                \/ SM_6!SM_Next_State
                \/ CM_6!CM_Next_State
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
\* Last modified Tue Apr 07 22:10:55 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase


