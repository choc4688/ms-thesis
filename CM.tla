

------------------------- MODULE CM -------------------------

EXTENDS Integers, Utility

\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };

CONSTANTS CM_POWER_UP, CM_INTEGRATE, CM_UNSYNC, CM_TENTATIVE_SYNC, CM_SYNC
TYPE_CM_states == {CM_POWER_UP, CM_INTEGRATE, CM_UNSYNC, CM_TENTATIVE_SYNC, CM_SYNC}




\*\* CM threshold values (High Integrity and 2 Fault Tolerance case)
\* cm_integrate_to_sync_threshold == 3
\* cm_integrate_to_wait_threshold == 2
\* cm_unsync_to_sync_threshold == 1\*3 (Temporary Testing in 1SM-1CM setup)*************
\* cm_unsync_to_tentative_threshold == 2
\* cm_tentative_to_unsync_threshold_async == 1\*2 (Temporary Testing in 1SM-1CM setup)*************
\* cm_tentative_to_unsync_threshold_sync == 1\*2 (Temporary Testing in 1SM-1CM setup)*************
\* cm_tentative_to_sync_threshold == 1\*3 (Temporary Testing in 1SM-1CM setup)*************
\* cm_sync_to_unsync_threshold == 2
\* cm_sync_to_sync_threshold == 1\*3 (Temporary Testing in 1SM-1CM setup)*************
\*
\*cm_compress_int == 0 \* Time when integration messages will be compressed by CM
\*
\*\* CM timeouts
\*cm_listen_timeout == integration_cycle_duration \* Timeout for CM_INTEGRATE state


CONSTANTS
cm_integrate_to_sync_threshold,
cm_integrate_to_wait_threshold,
cm_unsync_to_sync_threshold,
cm_unsync_to_tentative_threshold,
cm_tentative_to_unsync_threshold_async,
cm_tentative_to_unsync_threshold_sync,
cm_tentative_to_sync_threshold,
cm_sync_to_unsync_threshold,
cm_sync_to_sync_threshold,
cm_compress_int,
cm_listen_timeout



\*===============================================================================
\* CM Functions
\*===============================================================================
 
\* Compression Master function cm_best_integration_message
\*cm_best_integration_message [
\*    next_cm_message_out \in [TYPE_transparent_messages -> TYPE_message],
\*    idx \in TYPE_integration_cycles
\*] ==
\*    
\*    
\*    IF idx = max_integration_cycle-1
\*    THEN next_cm_message_out[idx]
\*    ELSE
\*      LET 
\*            curr == next_cm_message_out[idx]
\*            rest == cm_best_integration_message[next_cm_message_out, idx+1]
\*          IN
\*            IF mem2nat[curr.membership_new] > mem2nat[rest.membership_new]
\*            THEN curr
\*            ELSE rest



\*===============================================================================
\*Compression Master Module
\*===============================================================================


CONSTANT cm_master_id
CONSTANT cm_my_priority

\* INPUT
\*VARIABLE cm_channel_1_in
\*VARIABLE cm_channel_2_in


VARIABLE 
\* @type: Int -> TYPE_MESSAGE;
cm_message_in \* Incoming messages from SMs

VARIABLE cm_poweron_timeout \* Input from test_generator module. If true, then CM will poweron

\* OUTPUT
\*VARIABLE cm_channel_1_out
\*VARIABLE cm_channel_2_out

VARIABLE 
\* @type: Int -> TYPE_MESSAGE;
cm_message_out \* Outgoing messages to SMs

VARIABLE CM_local_sync_membership \* SMs in sync with myself


\* LOCAL
VARIABLE CM_local_timer
VARIABLE CM_local_clock
VARIABLE CM_state
VARIABLE CM_local_integration_cycle
VARIABLE CM_local_async_membership \* SMs not in sync. with myself


all_cm_vars == <<
cm_master_id,
cm_my_priority,

\*cm_channel_1_in,
cm_message_in,

cm_poweron_timeout,

\*cm_channel_1_out,
cm_message_out,

CM_local_sync_membership,
CM_local_timer,
CM_local_clock,
CM_state,
CM_local_integration_cycle,
CM_local_async_membership
>>


VARIABLE all_Ignore_vars



\*compressed_membership == \* Membership from all incoming messages of SMs
\*    [tm \in TYPE_transparent_messages |-> [id \in TYPE_SM_ids |-> 
\*          /\ cm_message_in[id].priority = cm_my_priority
\*          /\ ((cm_message_in[id].msg_type = integration /\
\*                    cm_message_in[id].membership_new[id] /\ 
\*                    cm_message_in[id].integration_cycle = tm) \/ 
\*              (cm_message_in[id].msg_type = coldstart /\
\*                tm = coldstart_index) \/ 
\*              (cm_message_in[id].msg_type = coldstart_ack /\
\*                tm = coldstart_ack_index))]] 
                
                
\*compressed_membership == 
    \*Think of a way to do this without the TM data structure setup
    \*Think of what this looks like for 1 channel for IN, CS, CA, and just do that for now. Expand later
    
    \*Check spec to confirm what this is supposed to do*******
         



\*next_cm_message_out == \* Outgoing message from CM
\*    [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> 
\*            IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = integration /\ 
\*                                            cm_message_in[id_a].integration_cycle = tm /\
\*                                            cm_message_in[id_a].priority = cm_my_priority)
\*            THEN
\*                [
\*                    priority |-> cm_my_priority,
\*                    msg_type |-> integration,
\*                    integration_cycle |-> tm,
\*                    membership_new |-> compressed_membership[tm]
\*                ]
\*            ELSE
\*                IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = coldstart /\ 
\*                                              cm_message_in[id_a].priority = cm_my_priority /\
\*                                              tm = coldstart_index)
\*                THEN
\*                    [
\*                        priority |-> cm_my_priority,
\*                        msg_type |-> coldstart,
\*                        integration_cycle |-> 0,
\*                        membership_new |-> compressed_membership[coldstart_index]
\*                    ]
\*                ELSE
\*                    IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = coldstart_ack /\ 
\*                                                  cm_message_in[id_a].priority = cm_my_priority /\
\*                                                  tm = coldstart_ack_index)
\*                    THEN
\*                        [
\*                            priority |-> cm_my_priority,
\*                            msg_type |-> coldstart_ack,
\*                            integration_cycle |-> 0,
\*                            membership_new |-> compressed_membership[coldstart_ack_index]
\*                        ]
\*                    ELSE empty_message
\*              
\*    ]]
    
    

\* ---------------SETTING UP FOR APALACHE-------------------------------------------------------------------------


\*compressed_membership == \* Membership from all incoming messages of SMs
\*    [tm \in TYPE_transparent_messages |-> [id \in TYPE_SM_ids |-> 
\*          /\ cm_message_in[id].priority = cm_my_priority
\*          /\ ((cm_message_in[id].msg_type = integration /\
\*                    cm_message_in[id].membership_new[id] /\ 
\*                    cm_message_in[id].integration_cycle = tm) \/ 
\*              (cm_message_in[id].msg_type = coldstart /\
\*                tm = coldstart_index) \/ 
\*              (cm_message_in[id].msg_type = coldstart_ack /\
\*                tm = coldstart_ack_index))]] 
                

\* @type: (Int -> Bool);    
compressed_membership_cs ==
    [id \in TYPE_SM_ids |->
        /\ cm_message_in[id].priority = cm_my_priority
        /\ (cm_message_in[id].msg_type = coldstart)
    ]    
    
    
\* @type: (Int -> Bool);     
compressed_membership_ca ==
    [id \in TYPE_SM_ids |->
        /\ cm_message_in[id].priority = cm_my_priority
        /\ (cm_message_in[id].msg_type = coldstart_ack)
    ]
      

\* @type: (Int -> Bool);         
compressed_membership_in ==
    [id \in TYPE_SM_ids |-> 
          /\ cm_message_in[id].priority = cm_my_priority
          /\ cm_message_in[id].msg_type = integration
          /\ cm_message_in[id].membership_new[id]
          /\ cm_message_in[id].integration_cycle = CM_local_integration_cycle
    ]



\* @type: Int -> TYPE_MESSAGE; 
next_cm_message_out ==
    [id \in TYPE_SM_ids |->
            IF (\E id_a \in TYPE_SM_ids : 
                        /\ cm_message_in[id_a].msg_type = integration
                        /\ cm_message_in[id_a].integration_cycle = CM_local_integration_cycle
                        /\ cm_message_in[id_a].priority = cm_my_priority
               )
            THEN
                [
                    priority |-> cm_my_priority,
                    msg_type |-> integration,
                    integration_cycle |-> cm_my_priority,
                    membership_new |-> compressed_membership_in
                ]  
            ELSE
                IF (\E id_a \in TYPE_SM_ids :
                            /\ cm_message_in[id_a].msg_type = coldstart
                            /\ cm_message_in[id_a].priority = cm_my_priority
                            /\ cm_message_in[id_a].integration_cycle = CM_local_integration_cycle
                    )
                THEN
                    [
                        priority |-> cm_my_priority,
                        msg_type |-> coldstart,
                        integration_cycle |-> 0,
                        membership_new |-> compressed_membership_cs
                    ]   
                ELSE
                    IF (\E id_a \in TYPE_SM_ids :
                                /\ cm_message_in[id_a].msg_type = coldstart_ack
                                /\ cm_message_in[id_a].priority = cm_my_priority
                                /\ cm_message_in[id_a].integration_cycle = CM_local_integration_cycle
                        )
                    THEN 
                        [
                            priority |-> cm_my_priority,
                            msg_type |-> coldstart_ack,
                            integration_cycle |-> 0,
                            membership_new |-> compressed_membership_ca
                        ]  
                    ELSE empty_message 
     ]                 
                                                    




\* @type: Int -> TYPE_MESSAGE; 
next_cm_message_out_block_cs == \* Outgoing message from CM, excluding coldstart
    [id \in TYPE_SM_ids |->
            IF (\E id_a \in TYPE_SM_ids : 
                        /\ cm_message_in[id_a].msg_type = integration
                        /\ cm_message_in[id_a].integration_cycle = CM_local_integration_cycle
                        /\ cm_message_in[id_a].priority = cm_my_priority
               )
            THEN
                [
                    priority |-> cm_my_priority,
                    msg_type |-> integration,
                    integration_cycle |-> cm_my_priority,
                    membership_new |-> compressed_membership_in
                ]   
            ELSE
                IF (\E id_a \in TYPE_SM_ids :
                            /\ cm_message_in[id_a].msg_type = coldstart_ack
                            /\ cm_message_in[id_a].priority = cm_my_priority
                            /\ cm_message_in[id_a].integration_cycle = CM_local_integration_cycle
                    )
                THEN 
                    [
                        priority |-> cm_my_priority,
                        msg_type |-> coldstart_ack,
                        integration_cycle |-> 0,
                        membership_new |-> compressed_membership_ca
                    ]  
                ELSE empty_message  
    ]


    
    

cm_current_async == \* SMs not in sync with myself
                [id \in TYPE_SM_ids |->
                        /\ next_cm_message_out[1].msg_type = integration
                        /\ next_cm_message_out[1].membership_new[id]
                        /\ (
                            \/ next_cm_message_out[1].integration_cycle /= CM_local_integration_cycle
                            \/ (next_cm_message_out[1].integration_cycle = CM_local_integration_cycle /\ CM_local_clock /= sm_receive_int-1)
                            )
                 ]
                         
                         
cm_best_in_message == next_cm_message_out[1] \*****************
                                            

    
    
\* ---------------END APALACHE SECTION-------------------------------------------------------------------------   
    
    
\*cm_current_async == \* SMs not in sync with myself
\*        [id \in TYPE_SM_ids |-> \E tm \in TYPE_transparent_messages :
\*                /\ next_cm_message_out[1][tm].msg_type = integration
\*                /\ next_cm_message_out[1][tm].membership_new[id]
\*                /\ (next_cm_message_out[1][tm].integration_cycle /= CM_local_integration_cycle \/
\*                        (next_cm_message_out[1][tm].integration_cycle = CM_local_integration_cycle /\
\*                        CM_local_clock /= sm_receive_int-1))]
    


\*next_cm_message_out_block_cs == \* Outgoing message from CM, excluding coldstart
\*    [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> 
\*            IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = integration /\ 
\*                                            cm_message_in[id_a].integration_cycle = tm /\
\*                                            cm_message_in[id_a].priority = cm_my_priority)
\*            THEN
\*                [
\*                    priority |-> cm_my_priority,
\*                    msg_type |-> integration,
\*                    integration_cycle |-> tm,
\*                    membership_new |-> compressed_membership[tm]
\*                ]
\*            ELSE
\*                IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = coldstart_ack /\ 
\*                                              cm_message_in[id_a].priority = cm_my_priority /\
\*                                              tm = coldstart_ack_index)
\*                THEN
\*                    [
\*                        priority |-> cm_my_priority,
\*                        msg_type |-> coldstart_ack,
\*                        integration_cycle |-> 0,
\*                        membership_new |-> compressed_membership[coldstart_ack_index]
\*                    ]
\*                ELSE empty_message
\*
\*    ]]


\*cm_best_in_message == cm_best_integration_message[next_cm_message_out[1], 0] \* Maximum membership integration message from among all outgoing integration messages



\*best_in_message ==
\*            LET
\*                priority_to_find == SM_integration_priority
\*            IN
\*                IF priority_to_find >= SM_current_priority
\*                THEN
\*                    max_message(priority_to_find)
\*                ELSE empty_message










CM_Init ==
        /\ CM_local_clock = 0
        /\ CM_local_integration_cycle = 0
        /\ CM_local_sync_membership = empty_membership
        /\ CM_local_async_membership = empty_membership
        /\ CM_local_timer = 0
        /\ CM_state = CM_POWER_UP
        
        /\ cm_message_out = [id \in TYPE_SM_ids |-> empty_message]
        /\ cm_message_in = [id \in TYPE_SM_ids |-> empty_message]


\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_POWER_UP state
\*----------------------------------------------------------------------------------------------------------------------------------------------

CM_Trans_POWER_UP_1 ==
        /\ CM_state = CM_POWER_UP
        /\ cm_poweron_timeout = FALSE
        
        /\ CM_state' = CM_POWER_UP
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            cm_message_in,
            
            cm_message_out,
            CM_local_sync_membership,
            CM_local_timer,
            CM_local_clock,
            CM_local_integration_cycle,
            CM_local_async_membership,
            all_Ignore_vars
            >>
        
CM_Trans_POWER_UP_2 ==
        /\ CM_state = CM_POWER_UP
        /\ cm_poweron_timeout = TRUE
        
        /\ CM_state' = CM_INTEGRATE
        /\ CM_local_timer' = cm_listen_timeout   
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            
            cm_message_out,
            CM_local_sync_membership,
            CM_local_clock,
            CM_local_integration_cycle,
            CM_local_async_membership,
            all_Ignore_vars
            >>           

\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_INTEGRATE state
\*----------------------------------------------------------------------------------------------------------------------------------------------          
            
CM_Trans_INTEGRATE_1 ==
        /\ CM_state = CM_INTEGRATE
        /\ CM_local_timer > 0     
        
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ (trans_best_msg.msg_type /= integration \/ trans_count < cm_integrate_to_sync_threshold)
                /\ CM_state' = CM_INTEGRATE
                /\ CM_local_timer' = decrement_timer(CM_local_timer)
                /\ CM_local_clock' = 0
                /\ CM_local_integration_cycle' = 0
                /\ CM_local_sync_membership' = empty_membership
                /\ CM_local_async_membership' = empty_membership
                
                /\ cm_message_out' = next_cm_message_out_block_cs
                
                /\ UNCHANGED <<
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >> 
                    
                    
CM_Trans_INTEGRATE_2 ==
        /\ CM_state = CM_INTEGRATE
        /\ CM_local_timer = 0
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ (trans_best_msg.msg_type /= integration \/ trans_count < cm_integrate_to_sync_threshold)
                /\ CM_state' = CM_UNSYNC
                /\ CM_local_clock' = 0
                /\ CM_local_integration_cycle' = 0
                /\ CM_local_sync_membership' = empty_membership
                /\ CM_local_async_membership' = empty_membership
                /\ cm_message_out' = next_cm_message_out_block_cs
                
                /\ UNCHANGED <<
                    CM_local_timer,
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >>       


CM_Trans_INTEGRATE_3 ==
        /\ CM_state = CM_INTEGRATE
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ trans_best_msg.msg_type = integration
                /\ mem2nat(trans_best_msg.membership_new) >= cm_integrate_to_sync_threshold
                
                /\ CM_state' = CM_SYNC
                /\ CM_local_timer' = 0
                /\ CM_local_clock' = inctime(cm_compress_int)
                /\ CM_local_integration_cycle' = trans_best_msg.integration_cycle
                /\ CM_local_sync_membership' = trans_best_msg.membership_new
                /\ CM_local_async_membership' = empty_membership
                /\ cm_message_out' = next_cm_message_out_block_cs      
                /\ UNCHANGED <<
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >>
  
  
  
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_UNSYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
          
CM_Trans_UNSYNC_1 ==
        /\ CM_state = CM_UNSYNC
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ (trans_best_msg.msg_type /= integration \/ trans_count < cm_unsync_to_sync_threshold)
                /\ (trans_best_msg.msg_type /= integration \/ trans_count < cm_unsync_to_tentative_threshold)
         
                /\ CM_state' = CM_UNSYNC
                /\ CM_local_timer' = 0
                /\ CM_local_clock' = 0
                /\ CM_local_integration_cycle' = 0
                /\ CM_local_sync_membership' = empty_membership
                /\ CM_local_async_membership' = empty_membership
                /\ cm_message_out' = next_cm_message_out 
                /\ UNCHANGED <<
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >>         
         
CM_Trans_UNSYNC_2 ==     
        /\ CM_state = CM_UNSYNC 
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ (trans_best_msg.msg_type /= integration \/ trans_count < cm_unsync_to_sync_threshold)
                /\ (trans_best_msg.msg_type = integration /\ trans_count >= cm_unsync_to_tentative_threshold)
                
                /\ CM_state' = CM_TENTATIVE_SYNC
                /\ CM_local_timer' = 0
                /\ CM_local_clock' = inctime(cm_compress_int)
                /\ CM_local_integration_cycle' = trans_best_msg.integration_cycle
                /\ CM_local_sync_membership' = trans_best_msg.membership_new
                /\ CM_local_async_membership' = empty_membership
                /\ cm_message_out' = next_cm_message_out
                
                /\ UNCHANGED <<
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >> 
                
                    
CM_Trans_UNSYNC_3 == 
        /\ CM_state = CM_UNSYNC 
        /\ \E trans_best_msg \in {cm_best_in_message}:
            \E trans_count \in {mem2nat(trans_best_msg.membership_new)}:
                /\ (trans_best_msg.msg_type = integration /\ trans_count >= cm_unsync_to_sync_threshold)
                    
                /\ CM_state' = CM_SYNC
                /\ CM_local_timer' = 0
                /\ CM_local_clock' = inctime(cm_compress_int)    
                /\ CM_local_integration_cycle' = trans_best_msg.integration_cycle
                /\ CM_local_sync_membership' = trans_best_msg.membership_new                    
                /\ CM_local_async_membership' = empty_membership
                /\ cm_message_out' = next_cm_message_out  
                /\ UNCHANGED <<
                    cm_master_id,
                    cm_my_priority,
                    all_Ignore_vars
                    >> 
  
        
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_TENTATIVE_SYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
        
CM_Trans_TENTATIVE_SYNC_1 ==
        /\ CM_state = CM_TENTATIVE_SYNC
        /\ CM_local_clock /= cm_compress_int

        /\ CM_state' = CM_TENTATIVE_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime(CM_local_clock)
        /\ CM_local_integration_cycle' = IF inctime(CM_local_clock) = cm_compress_int 
                                         THEN inc_integration_cycle(CM_local_integration_cycle)
                                         ELSE CM_local_integration_cycle 
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> CM_local_async_membership[id] = TRUE \/ cm_current_async[id] = TRUE]                              
        /\ cm_message_out' = next_cm_message_out
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            CM_local_sync_membership,
            all_Ignore_vars
            >>  
            
                      
CM_Trans_TENTATIVE_SYNC_2 ==
        /\ CM_state = CM_TENTATIVE_SYNC
        /\ CM_local_clock = cm_compress_int
        
        /\ \E trans_next_cm_msg_out \in {next_cm_message_out}: 
            \E trans_count \in {mem2nat(trans_next_cm_msg_out[1].membership_new)}:  
                \E trans_local_async_count \in {mem2nat(CM_local_async_membership)}:
                
                
                    /\ CM_state' =  IF trans_local_async_count >= cm_tentative_to_unsync_threshold_async
                                    THEN CM_UNSYNC
                                    ELSE
                                        IF trans_count >= cm_tentative_to_sync_threshold
                                        THEN CM_SYNC
                                        ELSE
                                            IF trans_count < cm_tentative_to_unsync_threshold_sync
                                            THEN CM_UNSYNC
                                            ELSE CM_TENTATIVE_SYNC
                                            
     
                    /\ CM_local_timer' = 0
                    /\ CM_local_clock' = inctime(CM_local_clock)
                    /\  CM_local_integration_cycle' = CM_local_integration_cycle
                    
            \*        /\ CM_local_sync_membership' = next_cm_message_out[1][CM_local_integration_cycle].membership_new
                    /\ CM_local_sync_membership' = trans_next_cm_msg_out[1].membership_new
                    
                    /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> cm_current_async[id] = TRUE]                             
                    /\ cm_message_out' = trans_next_cm_msg_out  
                    
                    /\ UNCHANGED <<
                        cm_master_id,
                        cm_my_priority,
                        all_Ignore_vars
                        >>  
     
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_SYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
     

CM_Trans_SYNC_1 ==
        /\ CM_state = CM_SYNC
        /\ CM_local_clock /= cm_compress_int
        
        /\ CM_state' = CM_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime(CM_local_clock)
        /\ CM_local_integration_cycle' = IF inctime(CM_local_clock) = cm_compress_int 
                                         THEN inc_integration_cycle(CM_local_integration_cycle)
                                         ELSE CM_local_integration_cycle 
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> CM_local_async_membership[id] = TRUE \/ cm_current_async[id] = TRUE]   
        /\ cm_message_out' = next_cm_message_out_block_cs
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            CM_local_sync_membership,
            all_Ignore_vars
            >>         
        
           
CM_Trans_SYNC_2 ==
        /\ CM_state = CM_SYNC
        /\ CM_local_clock = cm_compress_int
        
        /\ \E trans_next_cm_msg_out \in {next_cm_message_out}: 
        
            /\ CM_state' =  IF mem2nat(CM_local_async_membership) >= cm_sync_to_unsync_threshold 
                            THEN CM_INTEGRATE 
                            ELSE 
    \*                            IF mem2nat[next_cm_message_out[1][CM_local_integration_cycle].membership_new] >= cm_sync_to_sync_threshold 
                                IF mem2nat(trans_next_cm_msg_out[1].membership_new) >= cm_sync_to_sync_threshold 
                                THEN CM_SYNC 
                                ELSE  CM_TENTATIVE_SYNC 
            /\ CM_local_timer' = integration_cycle_duration + 1
            /\ CM_local_clock' = inctime(CM_local_clock)
            /\ CM_local_integration_cycle' = CM_local_integration_cycle
            
    \*        /\ CM_local_sync_membership' = next_cm_message_out[1][CM_local_integration_cycle].membership_new
            /\ CM_local_sync_membership' = trans_next_cm_msg_out[1].membership_new
            
            /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> cm_current_async[id] = TRUE]                              
            /\ cm_message_out' = next_cm_message_out_block_cs  
            
            /\ UNCHANGED <<
                cm_master_id,
                cm_my_priority,
                all_Ignore_vars
                >> 
                   
             
\*CM_Trans_ELSE ==
\*        /\ CM_state' = CM_state  
\*        
\*        /\ UNCHANGED <<
\*            cm_master_id,
\*            cm_my_priority,
\*            CM_local_async_membership,
\*            CM_local_sync_membership,
\*            CM_local_timer,
\*            CM_local_clock,
\*            CM_local_integration_cycle,
\*            
\*            cm_channel_1_out
\*\*            cm_message_out,
\*\*            all_Ignore_vars
\*            >>         
     
       

\* -------------------------------

CM_Next_State ==
\*            \/ CM_Trans_POWER_UP_1
            \/ CM_Trans_POWER_UP_2
            \/ CM_Trans_INTEGRATE_1
            \/ CM_Trans_INTEGRATE_2
            \/ CM_Trans_INTEGRATE_3
            \/ CM_Trans_UNSYNC_1
            \/ CM_Trans_UNSYNC_2
            \/ CM_Trans_UNSYNC_3
            \/ CM_Trans_TENTATIVE_SYNC_1
            \/ CM_Trans_TENTATIVE_SYNC_2
            \/ CM_Trans_SYNC_1
            \/ CM_Trans_SYNC_2
\*            \/ CM_Trans_ELSE



=============================================================================
\* Modification History
\* Last modified Mon May 25 14:53:58 MDT 2026 by chase
\* Created Wed Mar 25 20:50:50 MDT 2026 by chase