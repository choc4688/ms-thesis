

------------------------- MODULE CM -------------------------

EXTENDS Integers, Utility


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



TYPE_CM_states == {CM_POWER_UP, CM_INTEGRATE, CM_UNSYNC, CM_TENTATIVE_SYNC, CM_SYNC}


\* CM threshold values (High Integrity and 2 Fault Tolerance case)

\* @type: Int;
 cm_integrate_to_sync_threshold == 3
 \* @type: Int;
 cm_integrate_to_wait_threshold == 2
 \* @type: Int;
 cm_unsync_to_sync_threshold == 3
 \* @type: Int;
 cm_unsync_to_tentative_threshold == 2
 \* @type: Int;
 cm_tentative_to_unsync_threshold_async == 2
 \* @type: Int;
 cm_tentative_to_unsync_threshold_sync == 2
 \* @type: Int;
 cm_tentative_to_sync_threshold == 3
 \* @type: Int;
 cm_sync_to_unsync_threshold == 2
 \* @type: Int;
 cm_sync_to_sync_threshold == 3

\* @type: Int;
cm_compress_int == 0 \* Time when integration messages will be compressed by CM

\* CM timeouts
\* @type: Int;
cm_listen_timeout == integration_cycle_duration \* Timeout for CM_INTEGRATE state



\*===============================================================================
\* CM Functions
\*===============================================================================
 
\* Compression Master function cm_best_integration_message


\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };




\*cm_best_integration_message[
\*    next_cm_message_out \in [TYPE_transparent_messages -> TYPE_message],
\*    idx \in TYPE_integration_cycles
\*] ==
\*    IF idx = max_integration_cycle-1
\*    THEN next_cm_message_out[idx]
\*    ELSE
\*      LET 
\*            curr == next_cm_message_out[idx]
\*            rest == cm_best_integration_message[next_cm_message_out, idx+1]
\*          IN
\*            IF mem2nat(curr.membership_new] > mem2nat(rest.membership_new]
\*            THEN curr
\*            ELSE rest


\* ----: (Int -> TYPE_MESSAGE, Int) => TYPE_MESSAGE;
\*cm_best_integration_message(local_next_cm_message_out, idx) ==
\*  LET
\*    candidates ==
\*      { local_next_cm_message_out[i] :
\*            i \in idx..(max_integration_cycle-1) }
\*  IN
\*    CHOOSE m \in candidates :
\*      \A m2 \in candidates :
\*        mem2nat(m.membership_new) >= mem2nat(m2.membership_new)
        
        
\* @type: (Int -> TYPE_MESSAGE, Int) => TYPE_MESSAGE;
cm_best_integration_message(local_next_cm_message_out, idx) ==
  LET
    \* The set of messages to compare
    candidates == { local_next_cm_message_out[i] : i \in idx..(max_integration_cycle-1) }
  IN
    \* Handle the case where the set might be empty to avoid CHOOSE errors
    IF candidates = {} THEN empty_message
    ELSE
      CHOOSE m \in candidates :
        \A m2 \in candidates :
          mem2nat(m.membership_new) >= mem2nat(m2.membership_new)






\*(* Helper operator: pick the message with bigger membership *)
\*(* -------: (TYPE_MESSAGE, TYPE_MESSAGE) => TYPE_MESSAGE; *)
\*BetterMsg [
\*    msg1 \in TYPE_message,
\*    msg2 \in TYPE_message
\*] ==
\*\*BetterMsg[msg1, msg2) ==
\*    IF mem2nat(msg1.membership_new] >= mem2nat(msg2.membership_new] THEN msg1 ELSE msg2
\*    
\*(* Non-recursive version starting at idx *)
\*(* ------: (Int -> TYPE_MESSAGE, Int) => TYPE_MESSAGE; *)
\*\*cm_best_integration_message(local_next_cm_message_out, idx) 
\*
\*cm_best_integration_message[
\*    local_next_cm_message_out \in [TYPE_transparent_messages -> TYPE_message],
\*    idx \in TYPE_integration_cycles
\*] ==
\*    IF idx = 1 THEN
\*        LET
\*            m1 == local_next_cm_message_out[1]
\*            m2 == BetterMsg[m1, local_next_cm_message_out[2]]
\*            m3 == BetterMsg[m2, local_next_cm_message_out[3]]
\*            m4 == BetterMsg[m3, local_next_cm_message_out[4]]
\*            m5 == BetterMsg[m4, local_next_cm_message_out[5]]
\*            m6 == BetterMsg[m5, local_next_cm_message_out[6]]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 2 THEN
\*        LET
\*            m2 == local_next_cm_message_out[2]
\*            m3 == BetterMsg[m2, local_next_cm_message_out[3]]
\*            m4 == BetterMsg[m3, local_next_cm_message_out[4]]
\*            m5 == BetterMsg[m4, local_next_cm_message_out[5]]
\*            m6 == BetterMsg[m5, local_next_cm_message_out[6]]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 3 THEN
\*        LET
\*            m3 == local_next_cm_message_out[3]
\*            m4 == BetterMsg[m3, local_next_cm_message_out[4]]
\*            m5 == BetterMsg[m4, local_next_cm_message_out[5]]
\*            m6 == BetterMsg[m5, local_next_cm_message_out[6]]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 4 THEN
\*        LET
\*            m4 == local_next_cm_message_out[4]
\*            m5 == BetterMsg[m4, local_next_cm_message_out[5]]
\*            m6 == BetterMsg[m5, local_next_cm_message_out[6]]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 5 THEN
\*        LET
\*            m5 == local_next_cm_message_out[5]
\*            m6 == BetterMsg[m5, local_next_cm_message_out[6]]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 6 THEN
\*        LET
\*            m6 == local_next_cm_message_out[6]
\*            m7 == BetterMsg[m6, local_next_cm_message_out[7]]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE IF idx = 7 THEN
\*        LET
\*            m7 == local_next_cm_message_out[7]
\*            m8 == BetterMsg[m7, local_next_cm_message_out[8]]
\*        IN m8
\*    ELSE
\*        local_next_cm_message_out[8]





\*===============================================================================
\*Compression Master Module
\*===============================================================================


CONSTANT 
    \* @type: Int;
    cm_master_id
CONSTANT 
    \* @type: Int;
    cm_my_priority


\* INPUT
VARIABLE 
    \* @type: Int -> TYPE_MESSAGE;
    cm_message_in \* Incoming messages from SMs
VARIABLE 
    \* @type: Bool;
    cm_poweron_timeout \* Input from test_generator module. If true, then CM will poweron


\* OUTPUT
VARIABLE 
    \* @type: Int -> (Int -> TYPE_MESSAGE);
    cm_message_out \* Outgoing messages to SMs
    
VARIABLE 
    \* @type: Int -> Bool;
    CM_local_sync_membership \* SMs in sync with myself


\* LOCAL
VARIABLE 
    \* @type: Int;
    CM_local_timer
VARIABLE 
    \* @type: Int;
    CM_local_clock
VARIABLE 
    \* @type: Str;
    CM_state
VARIABLE 
    \* @type: Int;
    CM_local_integration_cycle
VARIABLE 
    \* @type: Int -> Bool;
    CM_local_async_membership \* SMs not in sync. with myself


all_cm_vars == <<
cm_master_id,
cm_my_priority,
cm_message_in,
cm_poweron_timeout,
cm_message_out,
CM_local_sync_membership,
CM_local_timer,
CM_local_clock,
CM_state,
CM_local_integration_cycle,
CM_local_async_membership
>>

VARIABLE 
\* @type: <<
\*    Int -> (Int -> TYPE_MESSAGE),
\*    Int -> TYPE_MESSAGE,
\*    Int,
\*    Int,
\*    Int,
\*    SM_STATE,
\*    Int,
\*    Int,
\*    Int -> Bool,
\*    Int -> Bool,
\*    Int,
\*    Int,
\*    Int,
\*    Bool,
\*    Int,
\*    Int
\*    >>;
all_SM_vars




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



\* No longer nested, probably performs better for Apalache*****
\* @type: (Int) => (Int -> Bool);
compressed_membership(tm) ==
    [id \in TYPE_SM_ids |-> 
        /\ cm_message_in[id].priority = cm_my_priority
        /\ ((cm_message_in[id].msg_type = integration /\
             cm_message_in[id].membership_new[id] /\ 
             cm_message_in[id].integration_cycle = tm) \/ 
            (cm_message_in[id].msg_type = coldstart /\
             tm = coldstart_index) \/ 
            (cm_message_in[id].msg_type = coldstart_ack /\
             tm = coldstart_ack_index))]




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
    
    
    
    
\*Faster than the above version b/c it only calculates the message for the specific id and tm actually used
\* rather than for all other N-1 msgs in the table.    
\* @type: (Int, Int) => TYPE_MESSAGE;
next_cm_message_out(id, tm) ==
    LET 
        \* Find if any SM is sending a valid message for this specific TM slot
        exists_int == \E id_a \in TYPE_SM_ids : 
                        /\ cm_message_in[id_a].msg_type = integration 
                        /\ cm_message_in[id_a].integration_cycle = tm 
                        /\ cm_message_in[id_a].priority = cm_my_priority
                        
        exists_cs  == \E id_a \in TYPE_SM_ids : 
                        /\ cm_message_in[id_a].msg_type = coldstart 
                        /\ cm_message_in[id_a].priority = cm_my_priority 
                        /\ tm = coldstart_index
                        
        exists_ack == \E id_a \in TYPE_SM_ids : 
                        /\ cm_message_in[id_a].msg_type = coldstart_ack 
                        /\ cm_message_in[id_a].priority = cm_my_priority 
                        /\ tm = coldstart_ack_index
    IN
    CASE exists_int -> [ priority          |-> cm_my_priority,
                         msg_type          |-> integration,
                         integration_cycle |-> tm,
                         membership_new    |-> compressed_membership(tm) ]
                         
      [] exists_cs  -> [ priority          |-> cm_my_priority,
                         msg_type          |-> coldstart,
                         integration_cycle |-> 0,
                         membership_new    |-> compressed_membership(coldstart_index) ]
                         
      [] exists_ack -> [ priority          |-> cm_my_priority,
                         msg_type          |-> coldstart_ack,
                         integration_cycle |-> 0,
                         membership_new    |-> compressed_membership(coldstart_ack_index) ]
                         
      [] OTHER      -> empty_message


next_cm_message_out_block_cs == \* Outgoing message from CM, excluding coldstart
    [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> 
            IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = integration /\ 
                                            cm_message_in[id_a].integration_cycle = tm /\
                                            cm_message_in[id_a].priority = cm_my_priority)
            THEN
                [
                    priority |-> cm_my_priority,
                    msg_type |-> integration,
                    integration_cycle |-> tm,
                    membership_new |-> compressed_membership(tm)
                ]
            ELSE
                IF (\E id_a \in TYPE_SM_ids : cm_message_in[id_a].msg_type = coldstart_ack /\ 
                                              cm_message_in[id_a].priority = cm_my_priority /\
                                              tm = coldstart_ack_index)
                THEN
                    [
                        priority |-> cm_my_priority,
                        msg_type |-> coldstart_ack,
                        integration_cycle |-> 0,
                        membership_new |-> compressed_membership(coldstart_ack_index)
                    ]
                ELSE empty_message

    ]]

\*cm_best_in_message == cm_best_integration_message(next_cm_message_out[1], 0) \* Maximum membership integration message from among all outgoing integration messages


\* This is now a parameterless operator
cm_best_in_message == 
    LET 
        \* Build a local mapping for SM ID 1 across all possible cycles
        \* Apalache handles this well because the domain is just a range of Ints
        msg_map == [tm \in 0..(max_integration_cycle-1) |-> next_cm_message_out(1, tm)]
    IN 
    cm_best_integration_message(msg_map, 0)



cm_current_async == \* SMs not in sync with myself
        [id \in TYPE_SM_ids |-> \E tm \in TYPE_transparent_messages :
                /\ next_cm_message_out(1, tm).msg_type = integration
                /\ next_cm_message_out(1, tm).membership_new[id]
                /\ (next_cm_message_out(1, tm).integration_cycle /= CM_local_integration_cycle \/
                        (next_cm_message_out(1, tm).integration_cycle = CM_local_integration_cycle /\
                        CM_local_clock /= sm_receive_int-1))]



CM_Init ==
        /\ CM_local_clock = 0
        /\ CM_local_integration_cycle = 0
        /\ CM_local_sync_membership = empty_membership
        /\ CM_local_async_membership = empty_membership
        /\ CM_local_timer = 0
        /\ CM_state = CM_POWER_UP
        /\ cm_message_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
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
            cm_message_out,
            CM_local_sync_membership,
            CM_local_timer,
            CM_local_clock,
            CM_local_integration_cycle,
            CM_local_async_membership,
            all_SM_vars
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
            all_SM_vars
            >>           

\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_INTEGRATE state
\*----------------------------------------------------------------------------------------------------------------------------------------------

CM_Trans_INTEGRATE_1 ==
        /\ CM_state = CM_INTEGRATE
        /\ CM_local_timer > 0
        /\ ~(cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_integrate_to_sync_threshold)

        /\ CM_state' = CM_INTEGRATE
        /\ CM_local_timer' = decrement_timer[CM_local_timer]
        /\ CM_local_clock' = 0
        /\ CM_local_integration_cycle' = 0
        /\ CM_local_sync_membership' = empty_membership
        /\ CM_local_async_membership' = empty_membership
        /\ cm_message_out' = next_cm_message_out_block_cs
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>        

CM_Trans_INTEGRATE_2 ==
        /\ CM_state = CM_INTEGRATE
        /\ CM_local_timer = 0
        /\ ~(cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_integrate_to_sync_threshold)
        
        /\ CM_state' = CM_UNSYNC
        /\ CM_local_timer' = decrement_timer[CM_local_timer]
        /\ CM_local_clock' = 0
        /\ CM_local_integration_cycle' = 0
        /\ CM_local_sync_membership' = empty_membership
        /\ CM_local_async_membership' = empty_membership
        /\ cm_message_out' = next_cm_message_out_block_cs
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>         
        
CM_Trans_INTEGRATE_3 ==
        /\ CM_state = CM_INTEGRATE
        /\ (cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_integrate_to_sync_threshold)
        
        /\ CM_state' = CM_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[cm_compress_int]
        /\ CM_local_integration_cycle' = cm_best_in_message.integration_cycle
        /\ CM_local_sync_membership' = cm_best_in_message.membership_new
        /\ CM_local_async_membership' = empty_membership
        /\ cm_message_out' = next_cm_message_out_block_cs
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>         
  
  
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_UNSYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
 
CM_Trans_UNSYNC_1 ==
        /\ CM_state = CM_UNSYNC
        /\ ~(cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_unsync_to_sync_threshold)
        /\ ~(cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_unsync_to_tentative_threshold)
  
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
            all_SM_vars
            >>         
        
        
CM_Trans_UNSYNC_2 ==
        /\ CM_state = CM_UNSYNC       
        /\ ~(cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_unsync_to_sync_threshold)  
        /\ (cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_unsync_to_tentative_threshold)    
        
        /\ CM_state' = CM_TENTATIVE_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[cm_compress_int]
        /\ CM_local_integration_cycle' = cm_best_in_message.integration_cycle
        /\ CM_local_sync_membership' = cm_best_in_message.membership_new
        /\ CM_local_async_membership' = empty_membership
        /\ cm_message_out' = next_cm_message_out
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>         
     
        
CM_Trans_UNSYNC_3 ==     
        /\ CM_state = CM_UNSYNC 
        /\ (cm_best_in_message.msg_type = integration /\ mem2nat(cm_best_in_message.membership_new) >= cm_unsync_to_sync_threshold)
        
        /\ CM_state' = CM_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[cm_compress_int]
        /\ CM_local_integration_cycle' = cm_best_in_message.integration_cycle
        /\ CM_local_sync_membership' = cm_best_in_message.membership_new
        /\ CM_local_async_membership' = empty_membership
        /\ cm_message_out' = next_cm_message_out
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>              
  
        
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_TENTATIVE_SYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
        
CM_Trans_TENTATIVE_SYNC_1 ==
        /\ CM_state = CM_TENTATIVE_SYNC
        /\ CM_local_clock /= cm_compress_int

        /\ CM_state' = CM_TENTATIVE_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[CM_local_clock]
        /\ CM_local_integration_cycle' = IF inctime[CM_local_clock] = cm_compress_int 
                                         THEN inc_integration_cycle[CM_local_integration_cycle]
                                         ELSE CM_local_integration_cycle 
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> CM_local_async_membership[id] = TRUE \/ cm_current_async[id] = TRUE]                              
        /\ cm_message_out' = next_cm_message_out
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            CM_local_sync_membership,
            all_SM_vars
            >>         


CM_Trans_TENTATIVE_SYNC_2 ==
        /\ CM_state = CM_TENTATIVE_SYNC
        /\ CM_local_clock = cm_compress_int

        /\ CM_state' = IF mem2nat(CM_local_async_membership) >= cm_tentative_to_unsync_threshold_async 
                       THEN CM_UNSYNC 
                       ELSE 
                            IF mem2nat(next_cm_message_out[1][CM_local_integration_cycle].membership_new) >= cm_tentative_to_sync_threshold 
                            THEN CM_SYNC 
                            ELSE IF mem2nat(next_cm_message_out[1][CM_local_integration_cycle].membership_new) < cm_tentative_to_unsync_threshold_sync
                                 THEN CM_UNSYNC
                                 ELSE CM_TENTATIVE_SYNC       
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[CM_local_clock]
        /\  CM_local_integration_cycle' = CM_local_integration_cycle
        /\ CM_local_sync_membership' = next_cm_message_out[1][CM_local_integration_cycle].membership_new
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> cm_current_async[id] = TRUE]                             
        /\ cm_message_out' = next_cm_message_out  
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>             
     
     
     
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* CM_SYNC state
\*----------------------------------------------------------------------------------------------------------------------------------------------
     

CM_Trans_SYNC_1 ==
        /\ CM_state = CM_SYNC
        /\ CM_local_clock /= cm_compress_int
        
        /\ CM_state' = CM_SYNC
        /\ CM_local_timer' = 0
        /\ CM_local_clock' = inctime[CM_local_clock]
        /\ CM_local_integration_cycle' = IF inctime[CM_local_clock] = cm_compress_int 
                                         THEN inc_integration_cycle[CM_local_integration_cycle]
                                         ELSE CM_local_integration_cycle 
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> CM_local_async_membership[id] = TRUE \/ cm_current_async[id] = TRUE]   
        /\ cm_message_out' = next_cm_message_out_block_cs
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            CM_local_sync_membership,
            all_SM_vars
            >>         
        
     
CM_Trans_SYNC_2 ==
        /\ CM_state = CM_SYNC
        /\ CM_local_clock = cm_compress_int
        
        /\ CM_state' =  IF mem2nat(CM_local_async_membership) >= cm_sync_to_unsync_threshold 
                        THEN CM_INTEGRATE 
                        ELSE 
                            IF mem2nat(next_cm_message_out[1][CM_local_integration_cycle].membership_new) >= cm_sync_to_sync_threshold 
                            THEN CM_SYNC 
                            ELSE  CM_TENTATIVE_SYNC 
        /\ CM_local_timer' = integration_cycle_duration + 1
        /\ CM_local_clock' = inctime[CM_local_clock]
        /\ CM_local_integration_cycle' = CM_local_integration_cycle
        /\ CM_local_sync_membership' = next_cm_message_out[1][CM_local_integration_cycle].membership_new
        /\ CM_local_async_membership' = [id \in TYPE_SM_ids |-> cm_current_async[id] = TRUE]                              
        /\ cm_message_out' = next_cm_message_out_block_cs  
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            all_SM_vars
            >>               
     
CM_Trans_ELSE ==
        /\ CM_state' = CM_state  
        
        /\ UNCHANGED <<
            cm_master_id,
            cm_my_priority,
            CM_local_async_membership,
            CM_local_sync_membership,
            CM_local_timer,
            CM_local_clock,
            CM_local_integration_cycle,
            cm_message_out,
            all_SM_vars
            >>         
     
       

\* -------------------------------

CM_Next_State ==
            \/ CM_Trans_POWER_UP_1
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
            \/ CM_Trans_ELSE



=============================================================================
\* Modification History
\* Last modified Wed Apr 08 16:25:39 MDT 2026 by chase
\* Created Wed Mar 25 20:50:50 MDT 2026 by chase