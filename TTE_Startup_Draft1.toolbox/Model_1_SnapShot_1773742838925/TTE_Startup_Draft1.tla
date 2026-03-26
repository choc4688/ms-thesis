------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, Utility



\*VARIABLES SM_messages_out, CM_messages_out, SM_messages_in, CM_messages_in




TYPE_SM_messages_out == [TYPE_SM_ids -> [TYPE_CM_ids -> TYPE_message]]
TYPE_CM_messages_out == [TYPE_CM_ids -> [TYPE_SM_ids -> [TYPE_transparent_messages -> TYPE_message]]]



\*Top_Next == 
\*        /\ CM_messages_in' =
\*                [j \in TYPE_CM_ids |-> [i \in TYPE_SM_ids |-> 
\*                    IF SM_messages_out[i][j] = empty_message 
\*                    THEN empty_message
\*                    ELSE SM_messages_out[i][j]
\*                ]]
\*        /\ SM_messages_in' = 
\*                [i \in TYPE_SM_ids |-> [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
\*                    IF CM_messages_out[j][i][z]/=empty_message
\*                    THEN CM_messages_out[j][i][z]
\*                    ELSE empty_message
\*                ]]]
\*                
\*        /\ UNCHANGED <<SM_messages_out, CM_messages_out>>
\*        
\*        
        
        
CONSTANT cm_poweron_timeout   
    
     
       
\* Initialize all messages to empty_message
\*Top_Init ==
\*        /\ Test_Setup
\*        
\*        /\ SM_Init
\*        /\ CM_Init
\*
\*        /\ CM_messages_in = [j \in TYPE_CM_ids |-> [i \in TYPE_SM_ids |-> empty_message]]
\*        /\ SM_messages_in = [i \in TYPE_SM_ids |-> [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]]
\*
\*        /\ CM_messages_out = [cm \in TYPE_CM_ids |-> [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]]
\*        /\ SM_messages_out = [sm \in TYPE_SM_ids |-> [ch \in TYPE_CM_ids |-> empty_message]]
\*  
\*          
\*SM_1 == INSTANCE SM WITH sm_master_id <- 1, sm_message_in <- SM_messages_in[1], sm_message_out <- SM_messages_out[1]
\*CM_2 == INSTANCE CM WITH cm_master_id <- 2, cm_message_in <- CM_messages_in[2], cm_message_out <- CM_messages_out[2]
\*         
    
    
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




\* Use this for the index setup later to reduce overall code******************
\*VARIABLE TOP_sm_message_in
\*VARIABLE TOP_sm_message_out
\*VARIABLE TOP_SM_current_priority
\*VARIABLE TOP_SM_state
\*VARIABLE TOP_SM_local_clock
\*VARIABLE TOP_SM_local_integration_cycle
\*VARIABLE TOP_SM_local_async_membership
\*VARIABLE TOP_SM_local_sync_membership
\*VARIABLE TOP_SM_local_timer
\*VARIABLE TOP_SM_num_stable_cycles
\*VARIABLE TOP_SM_num_unstable_cycles
\*VARIABLE TOP_flood_receive
\*VARIABLE TOP_SM_priority_timer



VARIABLES CM_2_local_sync_membership, CM_2_local_async_membership, CM_2_local_timer, CM_2_local_clock, CM_2_state, CM_2_local_integration_cycle
 
\*\* TESTING PARAMETERIZABILITY***********
\*VARIABLES TOP_SM_messages_out, TOP_CM_messages_out, TOP_SM_messages_in, TOP_CM_messages_in  
\*VARIABLES TOP_SM_current_priority, TOP_SM_priority_timer, TOP_SM_state, TOP_SM_local_clock, TOP_SM_local_integration_cycle, TOP_SM_local_async_membership, TOP_SM_local_sync_membership, TOP_SM_local_timer, TOP_SM_num_stable_cycles, TOP_SM_num_unstable_cycles, TOP_flood_receive 
\*VARIABLES TOP_CM_local_sync_membership, TOP_CM_local_async_membership, TOP_CM_local_timer, TOP_CM_local_clock, TOP_CM_state, TOP_CM_local_integration_cycle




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
    
    
\*SM_1 == INSTANCE SM WITH 
\*        \* Variables
\*        sm_master_id <- 1, 
\*        SM_default_priority <- 1,
\*        sm_message_in <- TOP_SM_messages_in[1], 
\*        sm_message_out <- TOP_SM_messages_out[1],
\*        SM_current_priority <- TOP_SM_current_priority[1],
\*        SM_state <- TOP_SM_state[1],
\*        SM_local_clock <- TOP_SM_local_clock[1],
\*        SM_local_integration_cycle <- TOP_SM_local_integration_cycle[1],
\*        SM_local_async_membership <- TOP_SM_local_async_membership[1],
\*        SM_local_sync_membership <- TOP_SM_local_sync_membership[1],
\*        SM_local_timer <- TOP_SM_local_timer[1],
\*        SM_num_stable_cycles <- TOP_SM_num_stable_cycles[1],
\*        SM_num_unstable_cycles <- TOP_SM_num_unstable_cycles[1],
\*        flood_receive <- TOP_flood_receive[1],
\*        SM_priority_timer <- TOP_SM_priority_timer[1],
\*        all_CM_vars <- <<TOP_CM_messages_out, TOP_CM_local_sync_membership, TOP_CM_local_async_membership, TOP_CM_local_timer, TOP_CM_local_clock, TOP_CM_state, TOP_CM_local_integration_cycle>>
\*          
        

   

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

\*CM_2 == INSTANCE CM WITH 
\*        cm_master_id <- 2, 
\*        cm_my_priority <- 1, \**************
\*        cm_message_in <- TOP_CM_messages_in[2], 
\*        cm_message_out <- TOP_CM_messages_out[2],
\*        CM_local_sync_membership <- TOP_CM_local_sync_membership[2],
\*        CM_local_async_membership <- TOP_CM_local_async_membership[2],
\*        CM_local_timer <- TOP_CM_local_timer[2],
\*        CM_local_clock <- TOP_CM_local_clock[2],
\*        CM_state <- TOP_CM_state[2],
\*        CM_local_integration_cycle <- TOP_CM_local_integration_cycle[2],
\*        all_SM_vars <- <<TOP_SM_messages_out, TOP_SM_current_priority, TOP_SM_priority_timer, TOP_SM_state, TOP_SM_local_clock, TOP_SM_local_integration_cycle, TOP_SM_local_async_membership, TOP_SM_local_sync_membership, TOP_SM_local_timer, TOP_SM_num_stable_cycles, TOP_SM_num_unstable_cycles, TOP_flood_receive >>
\*        
    
  
    
        
        
\*Top_Init ==
\*        /\ Test_Setup
\*
\*        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
\*        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
\*
\*        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\*        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
\*        
\*        /\ SM_Init
\*        /\ CM_Init
  
  
\*Top_Init ==
\*        /\ TOP_CM_messages_in[2] = [i \in TYPE_SM_ids |-> empty_message]
\*        /\ TOP_SM_messages_in[1] = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
\*
\*        /\ TOP_CM_messages_out[2] = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\*        /\ TOP_SM_messages_out[1] = [ch \in TYPE_CM_ids |-> empty_message]
\*        
\*        /\ SM_1!SM_Init
\*        /\ CM_2!CM_Init
        
Top_Init ==
        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]

        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        
        /\ SM_1!SM_Init
        /\ CM_2!CM_Init
          
   
           
        
Top_Next == 
        /\ CM_2_messages_in' = <<SM_1_messages_out[1], empty_message, empty_message, empty_message, empty_message, empty_message>>
        /\ SM_1_messages_in' = 
                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[1][z]
                ]]
                
        /\  (
                \/ SM_1!SM_Next_State
                \/ CM_2!CM_Next_State
            )    
              
        
            
            
\*Top_Type_OK == 
\*        /\ SM_messages_out \in TYPE_SM_messages_out
\*        /\ CM_messages_out \in TYPE_CM_messages_out


\*[S -> T]: Set of functions f with f[x] \in T for x \in S
\*TYPE_membership == [TYPE_SM_ids -> BOOLEAN]



\*TypeOK ==   /\ max_SM \in 0..6
\*            /\ max_channels \in 0..6 
\*            /\ SM_current_priority \in TYPE_SM_priority
\*            /\ SM_new_priority \in TYPE_SM_priority
        
        
        
        
\*CM_messages_in = 
\*      [[j:TYPE_CM_ids] [[i:TYPE_SM_ids] 
\*      IF SM_messages_out[i][j]/=empty_message THEN
\*        IF (j=1 OR j=3 OR j=5) AND
\*          ((before_clique_connectivity_SM_out[i][j] AND before_clique_connectivity_CM_in_from_SM[j][i]) OR
\*          (before_clique_connectivity_CM_in_from_CM[j][j+1] AND before_clique_connectivity_CM_out_to_CM[j+1][j] AND                                             
\*           before_clique_connectivity_SM_out[i][j+1] AND before_clique_connectivity_CM_in_from_SM[j+1][i])) 
\*        THEN SM_messages_out[i][j]
\*        ELSIF (j=2 OR j=4 OR j=6) AND
\*          ((before_clique_connectivity_SM_out[i][j] AND before_clique_connectivity_CM_in_from_SM[j][i]) OR
\*          (before_clique_connectivity_CM_in_from_CM[j][j-1] AND before_clique_connectivity_CM_out_to_CM[j-1][j] AND                                             
\*           before_clique_connectivity_SM_out[i][j-1] AND before_clique_connectivity_CM_in_from_SM[j-1][i])) 
\*        THEN SM_messages_out[i][j]
\*        ELSE empty_message  
\*        ENDIF
\*      ELSE empty_message    
\*      ENDIF]];        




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
\* Last modified Thu Mar 26 05:10:03 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase



