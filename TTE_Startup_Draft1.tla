------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, Utility


\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: MSG_TYPE, integration_cycle: Int, membership_new: Int -> Bool };
\* @typeAlias: TYPE_CONNECTION = <<TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE, TYPE_MESSAGE>>;


TYPE_SM_messages_out == [TYPE_SM_ids -> [TYPE_CM_ids -> TYPE_message]]
TYPE_CM_messages_out == [TYPE_CM_ids -> [TYPE_SM_ids -> [TYPE_transparent_messages -> TYPE_message]]]

       
        
        
CONSTANT 
\* @type: Bool;
cm_poweron_timeout   
    
     
       
    
    
\*VARIABLES 
\*\* @type: Int -> TYPE_MESSAGE;
\*SM_1_messages_out, 
\*\* @type: Int -> (Int -> TYPE_MESSAGE);
\*CM_1_messages_out, 
\*\* @type: Int -> (Int -> TYPE_MESSAGE);
\*SM_1_messages_in, 
\*\* @type: Int -> TYPE_MESSAGE;
\*CM_1_messages_in\*,
\*\* @type: Int -> TYPE_MESSAGE;
\*\*SM_2_messages_out,
\*\*\* @type: Int -> (Int -> TYPE_MESSAGE);
\*\*SM_2_messages_in

 
VARIABLES 
\* @type: Int;
SM_1_current_priority, 
\* @type: Int;
SM_1_priority_timer, 
\* @type: SM_STATE;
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


\*VARIABLES 
\*\* @type: Int;
\*SM_2_current_priority, 
\*\* @type: Int;
\*SM_2_priority_timer, 
\*\* @type: SM_STATE;
\*SM_2_state, 
\*\* @type: Int;
\*SM_2_local_clock, 
\*\* @type: Int;
\*SM_2_local_integration_cycle, 
\*\* @type: Int -> Bool;
\*SM_2_local_async_membership, 
\*\* @type: Int -> Bool;
\*SM_2_local_sync_membership, 
\*\* @type: Int;
\*SM_2_local_timer, 
\*\* @type: Int;
\*SM_2_num_stable_cycles, 
\*\* @type: Int;
\*SM_2_num_unstable_cycles, 
\*\* @type: Bool;
\*flood_receive_2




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
\* @type: SM_STATE;
SM_POWER_UP, 
\* @type: SM_STATE;
SM_INTEGRATE, 
\* @type: SM_STATE;
SM_UNSYNC, 
\* @type: SM_STATE;
SM_FLOOD, 
\* @type: SM_STATE;
SM_WAIT_4_CYCLE_START_CS, 
\* @type: SM_STATE;
SM_TENTATIVE_SYNC, 
\* @type: SM_STATE;
SM_SYNC, 
\* @type: SM_STATE;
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

\* CM Constants
CONSTANTS 
\* @type: CM_STATE;
CM_POWER_UP,
\* @type: CM_STATE;
CM_INTEGRATE, 
\* @type: CM_STATE;
CM_UNSYNC, 
\* @type: CM_STATE;
CM_TENTATIVE_SYNC, 
\* @type: CM_STATE;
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
\* @type: CM_STATE;
CM_1_state, 
\* @type: Int;
CM_1_local_integration_cycle


\* ACTUAL CONNECTIONS ARE SPECIFIED HERE*******************************  
VARIABLES SM_1_to_CM_1_Link, CM_1_to_SM_1_Link


SM_1 == INSTANCE SM WITH 
        \* Variables
        sm_master_id <- 1, 
        SM_default_priority <- 1,
        
\*        sm_message_in <- SM_1_messages_in, 
\*        sm_message_out <- SM_1_messages_out,
        sm_channel_1_in <- CM_1_to_SM_1_Link,
        sm_channel_1_out <- SM_1_to_CM_1_Link,
        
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
        
        \*all_CM_vars <- <<CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>
        all_CM_vars <- <<>>
        
        
\*SM_2 == INSTANCE SM WITH 
\*        \* Variables
\*        sm_master_id <- 2, 
\*        SM_default_priority <- 1,
\*        sm_message_in <- SM_2_messages_in, 
\*        sm_message_out <- SM_2_messages_out,
\*        SM_current_priority <- SM_2_current_priority,
\*        SM_state <- SM_2_state,
\*        SM_local_clock <- SM_2_local_clock,
\*        SM_local_integration_cycle <- SM_2_local_integration_cycle,
\*        SM_local_async_membership <- SM_2_local_async_membership,
\*        SM_local_sync_membership <- SM_2_local_sync_membership,
\*        SM_local_timer <- SM_2_local_timer,
\*        SM_num_stable_cycles <- SM_2_num_stable_cycles,
\*        SM_num_unstable_cycles <- SM_2_num_unstable_cycles,
\*        flood_receive <- flood_receive_2,
\*        SM_priority_timer <- SM_2_priority_timer,
\*        \*all_CM_vars <- <<CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>
\*        all_CM_vars <- <<>>
    

 \* -----------------------------------------------------------------  



CM_1 == INSTANCE CM WITH 
        cm_master_id <- 1, 
        cm_my_priority <- 1, \**************
        
\*        cm_message_in <- CM_1_messages_in, 
        cm_channel_1_in <- SM_1_to_CM_1_Link,
        cm_channel_1_out <- CM_1_to_SM_1_Link,
\*        cm_message_out <- CM_1_messages_out,
        
        CM_local_sync_membership <- CM_1_local_sync_membership,
        CM_local_async_membership <- CM_1_local_async_membership,
        CM_local_timer <- CM_1_local_timer,
        CM_local_clock <- CM_1_local_clock,
        CM_state <- CM_1_state,
        CM_local_integration_cycle <- CM_1_local_integration_cycle,
        \* all_SM_vars <- <<SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>
        all_SM_vars <- <<>>





\* --------------------------------------------------------------------------

        
Top_Init ==
\*        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
\*        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
\*
\*        /\ CM_1_messages_in = [i \in TYPE_SM_ids |-> empty_message]
\*        /\ CM_1_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]

        /\ SM_1!SM_Init
        /\ CM_1!CM_Init
        
        
\*        /\ SM_2!SM_Init
\*        /\ SM_2_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
\*        /\ SM_2_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        

       
          
          
          
\*Top_Next_Normal == 
\*
\*            /\  IF ENABLED SM_1!SM_Trans_FLOOD_5 
\*                THEN (SM_1!SM_Trans_FLOOD_5 /\ SM_1_priority_timer' = 7) \*****TEMPORARY TEST
\*                ELSE
\*
\*                \*Start CM_1 transitions
\*                \/ (
\*                    \/ CM_1!CM_Trans_POWER_UP_1
\*                    \/ CM_1!CM_Trans_POWER_UP_2
\*                    
\*                    \/ CM_1!CM_Trans_INTEGRATE_2
\*                    \/ CM_1!CM_Trans_INTEGRATE_3
\*                    \/ CM_1!CM_Trans_UNSYNC_1
\*                    \/ CM_1!CM_Trans_UNSYNC_2
\*                    \/ CM_1!CM_Trans_UNSYNC_3
\*                    \/ CM_1!CM_Trans_TENTATIVE_SYNC_1
\*                    \/ CM_1!CM_Trans_TENTATIVE_SYNC_2
\*                    \/ CM_1!CM_Trans_SYNC_1
\*                    
\*                    
\*                    ) \*End CM_1 transitions
\*            
\*                
\*                \*Start SM_1 transitions
\*                \/  (/\ (
\*                        \/ SM_1!SM_Trans_POWER_UP_1
\*                        \/ SM_1!SM_Trans_POWER_UP_2
\*                        \/ SM_1!SM_Trans_POWER_UP_3
\*                        \/ SM_1!SM_Trans_POWER_UP_4
\*                        \/ SM_1!SM_Trans_POWER_UP_5
\*                        \/ SM_1!SM_Trans_POWER_UP_6
\*                        \/ SM_1!SM_Trans_POWER_UP_7
\*                        \/ SM_1!SM_Trans_POWER_UP_8
\*                        \/ SM_1!SM_Trans_POWER_UP_9
\*                        \/ SM_1!SM_Trans_INTEGRATE_1
\*                        \/ SM_1!SM_Trans_INTEGRATE_2
\*                        \/ SM_1!SM_Trans_INTEGRATE_3
\*                        \/ SM_1!SM_Trans_INTEGRATE_4
\*                        
\*                        \/ SM_1!SM_Trans_UNSYNC_1
\*                        \/ SM_1!SM_Trans_UNSYNC_2
\*                        \/ SM_1!SM_Trans_UNSYNC_3
\*                        \/ SM_1!SM_Trans_UNSYNC_4
\*                        \/ SM_1!SM_Trans_UNSYNC_5
\*                        
\*                        \/ SM_1!SM_Trans_UNSYNC_7
\*                        \/ SM_1!SM_Trans_FLOOD_1
\*                        \/ SM_1!SM_Trans_FLOOD_2
\*                        
\*                        \/ SM_1!SM_Trans_FLOOD_4
\*                      
\*                        \/ SM_1!SM_Trans_FLOOD_6
\*                        
\*                        \/ SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_1
\*                        \/ SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_2
\*                        \/ SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_3
\*                        \/ SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_4
\*                        \/ SM_1!SM_Trans_WAIT_4_CYCLE_START_CS_5
\*                        \/ SM_1!SM_Trans_TENTATIVE_SYNC_1
\*                        \/ SM_1!SM_Trans_TENTATIVE_SYNC_2
\*                        \/ SM_1!SM_Trans_TENTATIVE_SYNC_3
\*                        \/ SM_1!SM_Trans_TENTATIVE_SYNC_4
\*                        \/ SM_1!SM_Trans_TENTATIVE_SYNC_5
\*                        
\*                        \/ SM_1!SM_Trans_SYNC_1
\*                        \/ SM_1!SM_Trans_SYNC_2
\*                        \/ SM_1!SM_Trans_SYNC_3
\*                        \/ SM_1!SM_Trans_SYNC_4
\*                        \/ SM_1!SM_Trans_SYNC_5
\*                        \/ SM_1!SM_Trans_SYNC_6
\*                        \/ SM_1!SM_Trans_SYNC_7
\*                        \/ SM_1!SM_Trans_SYNC_8
\*                        \/ SM_1!SM_Trans_SYNC_9
\*                        \/ SM_1!SM_Trans_SYNC_10
\*                        \/ SM_1!SM_Trans_STABLE_1
\*                        \/ SM_1!SM_Trans_STABLE_2
\*                        \/ SM_1!SM_Trans_STABLE_3
\*                        \/ SM_1!SM_Trans_STABLE_4
\*                        \/ SM_1!SM_Trans_STABLE_5
\*                        \/ SM_1!SM_Trans_STABLE_6
\*                        \/ SM_1!SM_Trans_STABLE_7
\*                        
\*                        )
\*        \*            /\ SM_Priority_Next
\*                        /\ SM_1_priority_timer' = 7 \*****TEMPORARY TEST  
\*                    
\*                    ) \*End SM_1 transitions
\*                
\*            /\ UNCHANGED <<CM_1_messages_in, SM_1_messages_in>>
\*  
\*                
\*Top_Next_Low_Priority == 
\*                    \/ CM_1!CM_Trans_INTEGRATE_1
\*\*                    \/ CM_1!CM_Trans_ELSE
\*                    \/ (/\ (
\*                                \/ SM_1!SM_Trans_INTEGRATE_5
\*                                \/ SM_1!SM_Trans_UNSYNC_6
\*                                \/ SM_1!SM_Trans_TENTATIVE_SYNC_6
\*                                \/ SM_1!SM_Trans_FLOOD_3
\*                                \/ SM_1!SM_Trans_FLOOD_7
\*\*                                \/ SM_1!SM_Trans_ELSE
\*                            )
\*                        /\ SM_1_priority_timer' = 7
\*                        )
\*                        
\*                    /\ UNCHANGED <<CM_1_messages_in, SM_1_messages_in>>
          



\*Top_Next_High == 
\*        LET
\*            CM_1_messages_in_new == [i \in 1..6 |-> IF i = 1 
\*                                                    THEN SM_1_messages_out[1] 
\*                                                    ELSE empty_message]
\*\*                                                        IF i = 2
\*\*                                                        THEN SM_2_messages_out[2] 
\*\*                                                        ELSE empty_message]
\*                                                        
\*            SM_1_messages_in_new == [j \in TYPE_CM_ids |->  IF j = 1
\*                                                            THEN [z \in TYPE_transparent_messages |-> CM_1_messages_out[1][z] ]
\*                                                            ELSE [z \in TYPE_transparent_messages |-> empty_message ]]
\*                                 
\*\*            SM_2_messages_in_new == [j \in TYPE_CM_ids |->  IF j = 2
\*\*                                                            THEN [z \in TYPE_transparent_messages |-> CM_1_messages_out[2][z] ]
\*\*                                                            ELSE [z \in TYPE_transparent_messages |-> empty_message ]]
\*            
\*            
\*        IN
\*\*            /\ (~(CM_1_messages_in = CM_1_messages_in_new) \/ ~(SM_1_messages_in = SM_1_messages_in_new) \/ ~(SM_2_messages_in = SM_2_messages_in_new))
\*            /\ (~(CM_1_messages_in = CM_1_messages_in_new) \/ ~(SM_1_messages_in = SM_1_messages_in_new))
\*            
\*            /\ CM_1_messages_in' = CM_1_messages_in_new
\*            /\ SM_1_messages_in' = SM_1_messages_in_new
\*\*            /\ SM_2_messages_in' = SM_2_messages_in_new
\*            
\*            /\ UNCHANGED <<CM_1_messages_out, 
\*                        CM_1_local_sync_membership, 
\*                        CM_1_local_async_membership, 
\*                        CM_1_local_timer, 
\*                        CM_1_local_clock, 
\*                        CM_1_state, 
\*                        CM_1_local_integration_cycle,
\*                        SM_1_messages_out, 
\*                        SM_1_current_priority, 
\*                        SM_1_priority_timer, 
\*                        SM_1_state, 
\*                        SM_1_local_clock, 
\*                        SM_1_local_integration_cycle, 
\*                        SM_1_local_async_membership, 
\*                        SM_1_local_sync_membership, 
\*                        SM_1_local_timer, 
\*                        SM_1_num_stable_cycles, 
\*                        SM_1_num_unstable_cycles, 
\*                        flood_receive_1\*,
\*                        
\*\*                        SM_2_messages_out, 
\*\*                        SM_2_current_priority, 
\*\*                        SM_2_priority_timer, 
\*\*                        SM_2_state, 
\*\*                        SM_2_local_clock, 
\*\*                        SM_2_local_integration_cycle, 
\*\*                        SM_2_local_async_membership, 
\*\*                        SM_2_local_sync_membership, 
\*\*                        SM_2_local_timer, 
\*\*                        SM_2_num_stable_cycles, 
\*\*                        SM_2_num_unstable_cycles, 
\*\*                        flood_receive_2
\*                        >>





\* @type: Bool;
Top_Next == 
        \* SM1 CONNECTIONS
        
\*        /\ CM_1_messages_in' =  [i \in 1..6 |-> IF i = 1 THEN SM_1_messages_out[2] ELSE empty_message]
\*        /\ SM_1_messages_in' = 
\*                [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
\*                        CM_1_messages_out[1][z]
\*                ]]
                
\*        /\  (
\*                /\ SM_1!SM_Next_State
\*                /\ CM_1!CM_Next_State
\*            )  
            
            
            /\ SM_1!SM_Next_State
            /\ CM_1!CM_Next_State

            
            
\*            IF ENABLED Top_Next_High
\*            THEN Top_Next_High
\*            ELSE
\*                /\ SM_1!SM_Next_State
\*                /\ CM_1!CM_Next_State
\*                
\*\*                /\ SM_2!SM_Next_State
\*\*                /\ UNCHANGED <<SM_1_messages_in, CM_1_messages_in, SM_2_messages_in>>
\*                /\ UNCHANGED <<SM_1_messages_in, CM_1_messages_in>>
            


\*        /\  IF ENABLED Top_Next_High \* Update links
\*            THEN Top_Next_High 
\*            ELSE 
\*                IF ENABLED Top_Next_Normal 
\*                THEN Top_Next_Normal 
\*                ELSE 
\*                    IF ENABLED Top_Next_Low_Priority
\*                    THEN Top_Next_Low_Priority
\*                    ELSE CM_1!CM_Trans_SYNC_2
        
                
                

              
            
              
              
              
              
              
              
        
        
\*SM_1_vars == <<SM_1_messages_in, SM_1_messages_out, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>
\*CM_1_vars == <<CM_1_messages_in, CM_1_messages_out, CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>                



SM_1_vars == <<SM_1_integration_priority, SM_1_coldstart_priority, SM_1_coldstart_ack_priority, SM_1_current_priority, SM_1_priority_timer, SM_1_state, SM_1_local_clock, SM_1_local_integration_cycle, SM_1_local_async_membership, SM_1_local_sync_membership, SM_1_local_timer, SM_1_num_stable_cycles, SM_1_num_unstable_cycles, flood_receive_1>>
CM_1_vars == <<CM_1_local_sync_membership, CM_1_local_async_membership, CM_1_local_timer, CM_1_local_clock, CM_1_state, CM_1_local_integration_cycle>>                



\*SM_2_vars == <<SM_2_messages_in, SM_2_messages_out, SM_2_current_priority, SM_2_priority_timer, SM_2_state, SM_2_local_clock, SM_2_local_integration_cycle, SM_2_local_async_membership, SM_2_local_sync_membership, SM_2_local_timer, SM_2_num_stable_cycles, SM_2_num_unstable_cycles, flood_receive_2>>


\*allVars == <<SM_1_vars, CM_1_vars, SM_2_vars>>
allVars == <<SM_1_vars, CM_1_vars, SM_1_to_CM_1_Link, CM_1_to_SM_1_Link>>

\* Forces Model to Progress. Avoids 'stuttering' step.
Top_Next_Fairness == WF_allVars(Top_Next)
            
            
Top_Spec == 

    /\ Top_Init
    /\ [][Top_Next]_allVars
    /\ Top_Next_Fairness





=============================================================================
\* Modification History
\* Last modified Fri May 08 11:18:50 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase


