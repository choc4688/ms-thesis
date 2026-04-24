--------------------------------- MODULE SM ---------------------------------

EXTENDS Utility

\* SM Definitions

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



\* SM threshold values (High Integrity and 2 Fault Tolerance case)
CONSTANT 
    \* @type: Int;
    sm_integrate_to_sync_threshold
sm_integrate_to_wait_threshold == max_SM
CONSTANT 
    \* @type: Int;
    sm_unsync_to_sync_threshold
sm_unsync_to_tentative_threshold == max_SM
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
    num_stable_cycles \* Number of stable integration cycles required for transition to SM_STABLE state
CONSTANT 
    \* @type: Int;
    num_unstable_cycles \* Number of unstable integration cycles required, before transition to SM_UNSYNC or SM_INTEGRATE state


sm_listen_timeout == 2 * integration_cycle_duration \* Timeout for SM_INTEGRATE state
sm_restart_timeout == 2 * integration_cycle_duration \* Timeout for SM_UNSYNC and SM_INTEGRATE states
sm_coldstart_timeout == 4 * integration_cycle_duration \* Timeout for SM_UNSYNC state
sm_priority_timeout == integration_cycle_duration - 1 \* Timeout for SM priority filter. The -1 ensures that SM priority is updated at completion of one integration cycle.
CONSTANT 
    \* @type: Int;
    sm_cs_offset_timeout \* Timeout for SM_FLOOD state
CONSTANT 
    \* @type: Int;
sm_ca_offset_timeout \* Timeout for SM_WAIT_4_CYCLE_START_CS state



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

TYPE_SM_states == {SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE}





\*----------------------------------------------------------------------------------------------------------------------------------------------
\* Functions to identify the highest priority integration message that has the largest membership vector, among all incoming messages
 

\* ------: (Int -> (Int -> TYPE_MESSAGE), Int, Int) => TYPE_MESSAGE;
\*max_message[msg_in, idx, integration_priority) ==
\*max_message[
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]],
\*    idx \in TYPE_integration_cycles,
\*    integration_priority \in TYPE_SM_priority
\*] ==
\*    IF msg_in[1][idx].priority = integration_priority /\
\*        (mem2nat(msg_in[1][idx].membership_new] >= mem2nat(msg_in[2][idx].membership_new] \/
\*         msg_in[2][idx].priority < integration_priority) /\
\*        (mem2nat(msg_in[1][idx].membership_new] >= mem2nat(msg_in[3][idx].membership_new] \/
\*         msg_in[3][idx].priority < integration_priority) /\
\*        (mem2nat(msg_in[1][idx].membership_new] >= mem2nat(msg_in[4][idx].membership_new] \/
\*         msg_in[4][idx].priority < integration_priority) /\
\*        (mem2nat(msg_in[1][idx].membership_new] >= mem2nat(msg_in[5][idx].membership_new] \/
\*         msg_in[5][idx].priority < integration_priority) /\
\*        (mem2nat(msg_in[1][idx].membership_new] >= mem2nat(msg_in[6][idx].membership_new] \/
\*         msg_in[6][idx].priority < integration_priority)
\*    THEN msg_in[1][idx]
\*    ELSE IF msg_in[2][idx].priority = integration_priority /\
\*             (mem2nat(msg_in[2][idx].membership_new] >= mem2nat(msg_in[1][idx].membership_new] \/
\*              msg_in[1][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[2][idx].membership_new] >= mem2nat(msg_in[3][idx].membership_new] \/
\*              msg_in[3][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[2][idx].membership_new] >= mem2nat(msg_in[4][idx].membership_new] \/
\*              msg_in[4][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[2][idx].membership_new] >= mem2nat(msg_in[5][idx].membership_new] \/
\*              msg_in[5][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[2][idx].membership_new] >= mem2nat(msg_in[6][idx].membership_new] \/
\*              msg_in[6][idx].priority < integration_priority)
\*    THEN msg_in[2][idx]
\*    ELSE IF msg_in[3][idx].priority = integration_priority /\
\*             (mem2nat(msg_in[3][idx].membership_new] >= mem2nat(msg_in[1][idx].membership_new] \/
\*              msg_in[1][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[3][idx].membership_new] >= mem2nat(msg_in[2][idx].membership_new] \/
\*              msg_in[2][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[3][idx].membership_new] >= mem2nat(msg_in[4][idx].membership_new] \/
\*              msg_in[4][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[3][idx].membership_new] >= mem2nat(msg_in[5][idx].membership_new] \/
\*              msg_in[5][idx].priority < integration_priority) /\
\*             (mem2nat(msg_in[3][idx].membership_new] >= mem2nat(msg_in[6][idx].membership_new] \/
\*              msg_in[6][idx].priority < integration_priority)
\*    THEN msg_in[3][idx]
\*    ELSE IF msg_in[4][idx].priority = integration_priority /\
\*         (mem2nat(msg_in[4][idx].membership_new] >= mem2nat(msg_in[1][idx].membership_new] \/
\*          msg_in[1][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[4][idx].membership_new] >= mem2nat(msg_in[2][idx].membership_new] \/
\*          msg_in[2][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[4][idx].membership_new] >= mem2nat(msg_in[3][idx].membership_new] \/
\*          msg_in[3][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[4][idx].membership_new] >= mem2nat(msg_in[5][idx].membership_new] \/
\*          msg_in[5][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[4][idx].membership_new] >= mem2nat(msg_in[6][idx].membership_new] \/
\*          msg_in[6][idx].priority < integration_priority)
\*    THEN msg_in[4][idx]
\*    ELSE IF msg_in[5][idx].priority = integration_priority /\
\*         (mem2nat(msg_in[5][idx].membership_new] >= mem2nat(msg_in[1][idx].membership_new] \/
\*          msg_in[1][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[5][idx].membership_new] >= mem2nat(msg_in[2][idx].membership_new] \/
\*          msg_in[2][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[5][idx].membership_new] >= mem2nat(msg_in[3][idx].membership_new] \/
\*          msg_in[3][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[5][idx].membership_new] >= mem2nat(msg_in[4][idx].membership_new] \/
\*          msg_in[4][idx].priority < integration_priority) /\
\*         (mem2nat(msg_in[5][idx].membership_new] >= mem2nat(msg_in[6][idx].membership_new] \/
\*          msg_in[6][idx].priority < integration_priority)
\*    THEN msg_in[5][idx]
\*    ELSE IF msg_in[6][idx].priority = integration_priority
\*    THEN msg_in[6][idx]
\*    ELSE empty_message

\*max_message[
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]],
\*    idx \in TYPE_integration_cycles,
\*    integration_priority \in TYPE_SM_priority
\*] ==

\* @type: (Int -> (Int -> TYPE_MESSAGE), Int, Int) => TYPE_MESSAGE;
max_message(msg_in, idx, integration_priority) ==
  LET 
    \* 1. Define the set of IDs that actually match the priority
    ValidCMs == { c \in TYPE_CM_ids : msg_in[c][idx].priority = integration_priority }
  IN
    IF ValidCMs = {} THEN empty_message
    ELSE
      \* 2. Choose the CM ID directly rather than creating a set of records.
      \* This is much easier for the SMT solver to handle.
      LET 
        bestCM == CHOOSE c \in ValidCMs : 
          \A other \in ValidCMs : 
            LET 
                cScore == mem2nat(msg_in[c][idx].membership_new)
                oScore == mem2nat(msg_in[other][idx].membership_new)
            IN 
                cScore > oScore \/ (cScore = oScore /\ c <= other)
      IN
        msg_in[bestCM][idx]




\*best_integration_message [
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]],
\*    idx \in TYPE_integration_cycles,
\*    integration_priority \in TYPE_SM_priority
\*] ==
\*    IF idx = max_integration_cycle-1 
\*    THEN max_message(msg_in, idx, integration_priority)
\*    ELSE
\*      LET
\*        curr == max_message(msg_in, idx, integration_priority)
\*        rest == best_integration_message(msg_in, idx+1, integration_priority)
\*      IN
\*        IF mem2nat(curr.membership_new) > mem2nat(rest.membership_new) THEN curr ELSE rest





\* 1. Define the set of candidate messages for the given range
(* @type: ((Int -> (Int -> TYPE_MESSAGE)), Int, Int) => Set(TYPE_MESSAGE); *)
RelevantMessages(msg_in, start_idx, priority) ==
    { max_message(msg_in, i, priority) : i \in start_idx..(max_integration_cycle-1) }

\* 2. Use CHOOSE to pick the "best" from that set
(* @type: ((Int -> (Int -> TYPE_MESSAGE)), Int, Int) => TYPE_MESSAGE; *)
best_integration_message(msg_in, start_idx, priority) ==
    LET 
        msgs == RelevantMessages(msg_in, start_idx, priority)
    IN
    CHOOSE m \in msgs : 
        \A other \in msgs : 
            mem2nat(m.membership_new) >= mem2nat(other.membership_new)








\*
\*(* -----: (TYPE_MESSAGE, TYPE_MESSAGE) => TYPE_MESSAGE; *)
\*SMBetterMsg [
\*    msg1 \in TYPE_message,
\*    msg2 \in TYPE_message
\*] ==
\*\*BetterMsg[msg1, msg2) ==
\*    IF mem2nat(msg1.membership_new] >= mem2nat(msg2.membership_new] THEN msg1 ELSE msg2
\*
\*
\*(* ----: ((Int -> (Int -> TYPE_MESSAGE)), Int, Int) => TYPE_MESSAGE; *)
\*\*best_integration_message(msg_in, idx, integration_priority) ==
\*best_integration_message [
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]],
\*    idx \in TYPE_integration_cycles,
\*    integration_priority \in TYPE_SM_priority
\*] ==
\*    IF idx = 1 THEN
\*        LET
\*            m1 == max_message[msg_in, 1, integration_priority]
\*            m2 == SMBetterMsg[m1, max_message[msg_in, 2, integration_priority]]
\*            m3 == SMBetterMsg[m2, max_message[msg_in, 3, integration_priority]]
\*            m4 == SMBetterMsg[m3, max_message[msg_in, 4, integration_priority]]
\*            m5 == SMBetterMsg[m4, max_message[msg_in, 5, integration_priority]]
\*            m6 == SMBetterMsg[m5, max_message[msg_in, 6, integration_priority]]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 2 THEN
\*        LET
\*            m2 == max_message[msg_in, 2, integration_priority]
\*            m3 == SMBetterMsg[m2, max_message[msg_in, 3, integration_priority]]
\*            m4 == SMBetterMsg[m3, max_message[msg_in, 4, integration_priority]]
\*            m5 == SMBetterMsg[m4, max_message[msg_in, 5, integration_priority]]
\*            m6 == SMBetterMsg[m5, max_message[msg_in, 6, integration_priority]]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 3 THEN
\*        LET
\*            m3 == max_message[msg_in, 3, integration_priority]
\*            m4 == SMBetterMsg[m3, max_message[msg_in, 4, integration_priority]]
\*            m5 == SMBetterMsg[m4, max_message[msg_in, 5, integration_priority]]
\*            m6 == SMBetterMsg[m5, max_message[msg_in, 6, integration_priority]]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 4 THEN
\*        LET
\*            m4 == max_message[msg_in, 4, integration_priority]
\*            m5 == SMBetterMsg[m4, max_message[msg_in, 5, integration_priority]]
\*            m6 == SMBetterMsg[m5, max_message[msg_in, 6, integration_priority]]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 5 THEN
\*        LET
\*            m5 == max_message[msg_in, 5, integration_priority]
\*            m6 == SMBetterMsg[m5, max_message[msg_in, 6, integration_priority]]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 6 THEN
\*        LET
\*            m6 == max_message[msg_in, 6, integration_priority]
\*            m7 == SMBetterMsg[m6, max_message[msg_in, 7, integration_priority]]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE IF idx = 7 THEN
\*        LET
\*            m7 == max_message[msg_in, 7, integration_priority]
\*            m8 == SMBetterMsg[m7, max_message[msg_in, 8, integration_priority]]
\*        IN m8
\*    ELSE
\*        max_message[msg_in, 8, integration_priority]




\* Function to compute highest priority among all incoming coldstart_ack messages
\* ****The original is flattened. Can I do some indexing instead to parameterize it?

\* -----: ((Int -> (Int -> TYPE_MESSAGE)), Int) => Int; 
\*max_priority[msg_in, idx) ==
\*max_priority[
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]],
\*    idx \in TYPE_transparent_messages
\*] ==
\*    IF msg_in[1][idx].priority >= msg_in[2][idx].priority /\
\*        msg_in[1][idx].priority >= msg_in[3][idx].priority /\
\*        msg_in[1][idx].priority >= msg_in[4][idx].priority /\
\*        msg_in[1][idx].priority >= msg_in[5][idx].priority /\
\*        msg_in[1][idx].priority >= msg_in[6][idx].priority
\*    THEN msg_in[1][idx].priority
\*    ELSE IF msg_in[2][idx].priority >= msg_in[1][idx].priority /\     
\*             msg_in[2][idx].priority >= msg_in[3][idx].priority /\
\*             msg_in[2][idx].priority >= msg_in[4][idx].priority /\
\*             msg_in[2][idx].priority >= msg_in[5][idx].priority /\
\*             msg_in[2][idx].priority >= msg_in[6][idx].priority
\*    THEN msg_in[2][idx].priority
\*    ELSE IF msg_in[3][idx].priority >= msg_in[1][idx].priority /\     
\*             msg_in[3][idx].priority >= msg_in[2][idx].priority /\
\*             msg_in[3][idx].priority >= msg_in[4][idx].priority /\
\*             msg_in[3][idx].priority >= msg_in[5][idx].priority /\
\*             msg_in[3][idx].priority >= msg_in[6][idx].priority
\*    THEN msg_in[3][idx].priority
\*    ELSE IF msg_in[4][idx].priority >= msg_in[1][idx].priority /\     
\*             msg_in[4][idx].priority >= msg_in[2][idx].priority /\
\*             msg_in[4][idx].priority >= msg_in[3][idx].priority /\
\*             msg_in[4][idx].priority >= msg_in[5][idx].priority /\
\*             msg_in[4][idx].priority >= msg_in[6][idx].priority
\*    THEN msg_in[4][idx].priority
\*    ELSE IF msg_in[5][idx].priority >= msg_in[1][idx].priority /\    
\*             msg_in[5][idx].priority >= msg_in[2][idx].priority /\
\*             msg_in[5][idx].priority >= msg_in[3][idx].priority /\
\*             msg_in[5][idx].priority >= msg_in[4][idx].priority /\
\*             msg_in[5][idx].priority >= msg_in[6][idx].priority
\*    THEN msg_in[5][idx].priority
\*    ELSE msg_in[6][idx].priority
    

\* @type: ((Int -> (Int -> TYPE_MESSAGE)), Int) => Int;    
max_priority(msg_in, idx) ==
  LET
    candidates ==
      { [cm |-> cm, p |-> msg_in[cm][idx].priority] :
            cm \in TYPE_CM_ids }
    best ==
      CHOOSE x \in candidates :
        \A y \in candidates :
          (x.p > y.p) \/
          (x.p = y.p /\ x.cm <= y.cm)
  IN
    best.p






\*\* Function to compute highest priority among all incoming integration messages and over all integration cycles              

\*max_integration_priority[
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]], 
\*    idx \in TYPE_integration_cycles
\*] ==
\*    IF idx = (max_integration_cycle - 1)
\*    THEN
\*        max_priority[msg_in, idx]
\*    ELSE
\*        LET
\*            curr == max_priority[msg_in, idx]
\*            rest == max_integration_priority[msg_in, idx + 1]
\*        IN
\*            IF curr >= rest THEN curr ELSE rest


\* @type: ((Int -> (Int -> TYPE_MESSAGE)), Int) => Int; 
max_integration_priority(msg_in, idx) ==
  LET
    candidates ==
      { [i |-> i, p |-> max_priority(msg_in, i)] :
            i \in idx..max_integration_cycle }
    best ==
      CHOOSE x \in candidates :
        \A y \in candidates :
          (x.p > y.p) \/
          (x.p = y.p /\ x.i <= y.i)
  IN
    best.p
            
\*            
\*(* ----: (Int, Int) => Int; *)
\*BetterPriority[
\*    p1 \in TYPE_SM_priority,
\*    p2 \in TYPE_SM_priority
\*]
\*== IF p1 >= p2 THEN p1 ELSE p2   
\*



\*max_integration_priority[
\*    msg_in \in [TYPE_CM_ids -> [TYPE_transparent_messages -> TYPE_message]], 
\*    idx \in TYPE_integration_cycles
\*] ==
\*    IF idx = 1 THEN
\*        LET
\*            p1 == max_priority[msg_in, 1]
\*            p2 == BetterPriority[p1, max_priority[msg_in, 2]]
\*            p3 == BetterPriority[p2, max_priority[msg_in, 3]]
\*            p4 == BetterPriority[p3, max_priority[msg_in, 4]]
\*            p5 == BetterPriority[p4, max_priority[msg_in, 5]]
\*            p6 == BetterPriority[p5, max_priority[msg_in, 6]]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 2 THEN
\*        LET
\*            p2 == max_priority[msg_in, 2]
\*            p3 == BetterPriority[p2, max_priority[msg_in, 3]]
\*            p4 == BetterPriority[p3, max_priority[msg_in, 4]]
\*            p5 == BetterPriority[p4, max_priority[msg_in, 5]]
\*            p6 == BetterPriority[p5, max_priority[msg_in, 6]]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 3 THEN
\*        LET
\*            p3 == max_priority[msg_in, 3]
\*            p4 == BetterPriority[p3, max_priority[msg_in, 4]]
\*            p5 == BetterPriority[p4, max_priority[msg_in, 5]]
\*            p6 == BetterPriority[p5, max_priority[msg_in, 6]]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 4 THEN
\*        LET
\*            p4 == max_priority[msg_in, 4]
\*            p5 == BetterPriority[p4, max_priority[msg_in, 5]]
\*            p6 == BetterPriority[p5, max_priority[msg_in, 6]]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 5 THEN
\*        LET
\*            p5 == max_priority[msg_in, 5]
\*            p6 == BetterPriority[p5, max_priority[msg_in, 6]]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 6 THEN
\*        LET
\*            p6 == max_priority[msg_in, 6]
\*            p7 == BetterPriority[p6, max_priority[msg_in, 7]]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE IF idx = 7 THEN
\*        LET
\*            p7 == max_priority[msg_in, 7]
\*            p8 == BetterPriority[p7, max_priority[msg_in, 8]]
\*        IN p8
\*    ELSE
\*        max_priority[msg_in, 8]         
\*            


\*===============================================================================
CONSTANT 
    \* @type: Int;
    sm_master_id
CONSTANT 
    \* @type: Int;
    SM_default_priority


\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };

VARIABLE 
    \* @type: Int -> (Int -> TYPE_MESSAGE);
    sm_message_in \* Incoming messages from CM
VARIABLE 
    \* @type: Int -> TYPE_MESSAGE;
    sm_message_out \* Outgoing message to CM


\*INPUTS
\*VARIABLE SM_current_priority \* Current priority value from priority filter
VARIABLE 
    \* @type: Bool;
    sm_poweron_timeout \* Input from test_generator module. If true, then SM will poweron
VARIABLE 
    \* @type: Bool;
    sm_sleep_timeout \* Input from test_generator module. If true, then SM will go to sleep

\*OUTPUTS
VARIABLE 
    \* @type: Str;
    SM_state
VARIABLE 
    \* @type: Int;
    SM_local_clock
VARIABLE 
    \* @type: Int;
    SM_local_integration_cycle
VARIABLE 
    \* @type: Int -> Bool;
    SM_local_async_membership \* SMs not in sync with myself
VARIABLE 
    \* @type: Int -> Bool;
    SM_local_sync_membership \*SMs in sync with myself


\*LOCAL
VARIABLE 
    \* @type: Int;
    SM_local_timer
VARIABLE 
    \* @type: Int;
    SM_num_stable_cycles \* Number of stable cycles encountered
VARIABLE 
    \* @type: Int;
    SM_num_unstable_cycles \* Number of unstable cycles encountered
VARIABLE 
    \* @type: Bool;
    flood_receive 
\* ^ Actual variables used in state transitions


\* '==' Operator has no domain. Can call with ()
\* Function has a specified domain like [x \in S] == ...


SM_integration_priority == max_integration_priority(sm_message_in, 0) \* Highest priority among all incoming integration messages
SM_coldstart_priority == max_priority(sm_message_in, coldstart_index) \* Highest priority among all incoming coldstart messages
SM_coldstart_ack_priority == max_priority(sm_message_in, coldstart_ack_index) \* Highest priority among all incoming coldstart_ack messages


SM_new_priority == \* New priority to which current priority should be updated
            IF SM_coldstart_priority >= SM_coldstart_ack_priority /\ SM_coldstart_priority >= SM_integration_priority
            THEN SM_coldstart_priority
            ELSE
                IF SM_coldstart_ack_priority >= SM_coldstart_priority /\ SM_coldstart_ack_priority >= SM_integration_priority
                THEN SM_coldstart_ack_priority
                ELSE SM_integration_priority



\*===============================================================================
\* SM Priority Filter Module
\*===============================================================================


VARIABLE 
    \* @type: Int;
    SM_current_priority \* Current priority value for the SM
VARIABLE 
    \* @type: Int;
    SM_priority_timer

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
        /\ SM_priority_timer' = IF SM_new_priority >= SM_current_priority THEN sm_priority_timeout ELSE decrement_timer[SM_priority_timer]



SM_Priority_Next ==
          IF SM_Priority_Trans_1_Guard
          THEN SM_Priority_Trans_1
          ELSE
            IF SM_Priority_Trans_2_Guard
            THEN SM_Priority_Trans_2
            ELSE SM_Priority_Trans_3



\*===============================================================================
\* SM Module
\*===============================================================================

        
best_in_message == \* Highest priority integration message with the largest membership vector
            IF SM_integration_priority >= SM_current_priority
            THEN best_integration_message(sm_message_in, 0, SM_integration_priority)
            ELSE empty_message

                

\* True if and only if a coldstart_ack message is received by the SM
coldstart_ack_pending == \E ch \in TYPE_CM_ids : (sm_message_in[ch][coldstart_ack_index].msg_type = coldstart_ack) /\
                                                 (sm_message_in[ch][coldstart_ack_index].priority >= SM_current_priority)
\* True if and only if a coldstart message is received by the SM
coldstart_pending == \E ch \in TYPE_CM_ids : /\ sm_message_in[ch][coldstart_index].msg_type = coldstart
                                             /\ sm_message_in[ch][coldstart_index].priority >= SM_current_priority
                                             /\ \E id \in TYPE_SM_ids : sm_message_in[ch][coldstart_index].membership_new[id] = TRUE /\ (id /= sm_master_id)
\* SMs not in sync with myself
current_async == [id \in TYPE_SM_ids |-> \E ch \in TYPE_CM_ids : \E tm \in TYPE_transparent_messages :
                                            /\ sm_message_in[ch][tm].priority >= SM_current_priority
                                            /\ sm_message_in[ch][tm].msg_type = integration
                                            /\ sm_message_in[ch][tm].membership_new[id] = TRUE
                                            /\ (sm_message_in[ch][tm].integration_cycle /= SM_local_integration_cycle \/
                                                (sm_message_in[ch][tm].integration_cycle = SM_local_integration_cycle /\ SM_local_clock /= sm_receive_int))
                ]



 \* Variables modeling non-deterministic reception order for messages from CMs
cs_ignore_states_ca == coldstart_ack_pending \* Condition when coldstart_ack messages will be processed in states that ignore coldstart messages
cs_ignore_states_cs == coldstart_ack_pending /\ coldstart_pending \* Condition when coldstart messages will be processed in states that ignore coldstart messages

cs_ignore_states_in == (~coldstart_ack_pending) \/   \* Condition when integration messages will be processed in states that ignore coldstart messages
                                (coldstart_ack_pending /\ (~coldstart_pending) /\ (SM_integration_priority > SM_coldstart_ack_priority)) \/
                                (coldstart_ack_pending /\ coldstart_pending /\ (SM_integration_priority > SM_coldstart_ack_priority \/ SM_coldstart_priority > SM_coldstart_ack_priority))

\* Condition when all messages will be ignored in states that ignore coldstart messages
cs_ignore_states_ignore == (coldstart_ack_pending /\ coldstart_pending /\ SM_coldstart_priority > SM_integration_priority /\ SM_coldstart_priority > SM_coldstart_ack_priority) \/
                       ((~coldstart_ack_pending) /\ coldstart_pending /\ SM_coldstart_priority > SM_integration_priority) \/ 
                       ((~coldstart_ack_pending) /\ (~coldstart_pending) /\ (best_in_message.msg_type /= integration))





\*VARIABLE wait_flood_unsync_ca \* Condition when coldstart_ack messages will be processed in states that do not ignore coldstart messages
wait_flood_unsync_ca == coldstart_ack_pending /\ 
                        ((~coldstart_pending) \/ 
                         (coldstart_pending /\ SM_coldstart_ack_priority > SM_integration_priority /\ SM_coldstart_ack_priority > SM_coldstart_priority) \/
                         (coldstart_pending /\ (SM_integration_priority > SM_coldstart_priority \/ SM_coldstart_ack_priority > SM_coldstart_priority))
                        )

wait_flood_unsync_cs == coldstart_pending \* Condition when coldstart messages will be processed in states that do not ignore coldstart messages

\* Condition when integration messages will be processed in SM_UNSYNC state
unsync_in == (~coldstart_ack_pending) \/
          (coldstart_ack_pending /\ (~coldstart_pending) /\ SM_integration_priority > SM_coldstart_ack_priority) \/
          (coldstart_ack_pending /\ coldstart_pending /\ SM_integration_priority > SM_coldstart_ack_priority /\ SM_integration_priority > SM_coldstart_priority) \/
          (coldstart_ack_pending /\ coldstart_pending /\ (SM_integration_priority > SM_coldstart_ack_priority \/ SM_coldstart_priority > SM_coldstart_ack_priority))

\* Condition when all messages will be ignored in SM_WAIT_4_CYCLE_START_CS and SM_FLOOD states
wait_flood_ignore == (~coldstart_ack_pending /\ coldstart_pending /\ SM_integration_priority > SM_coldstart_priority) \/
                  (coldstart_ack_pending /\ coldstart_pending /\ SM_integration_priority > SM_coldstart_priority /\ SM_integration_priority > SM_coldstart_ack_priority) \/
                  (~coldstart_ack_pending /\ ~coldstart_pending)

\* Condition when all messages will be ignored in SM_UNSYNC state
unsync_ignore == ~coldstart_ack_pending /\ ~coldstart_pending /\ (best_in_message.msg_type /= integration)



\* <<...>> = Ordered tuple / sequence of elements
all_SM_vars == 
                << 
                sm_message_in, 
                sm_message_out,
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
                
VARIABLE 
\* @type: <<
\*Int,
\*Int,
\*Int -> TYPE_MESSAGE,
\*Bool,
\*Int -> (Int -> TYPE_MESSAGE),
\*Int -> Bool,
\*Int,
\*Int,
\*SM_STATE,
\*Int,
\*Int -> Bool
\*>>;
all_CM_vars






  


SM_Init ==  /\ SM_state = SM_POWER_UP
            /\ SM_local_timer = 0
            /\ SM_local_clock = 0
            /\ SM_local_integration_cycle = 0
            /\ SM_local_sync_membership = empty_membership
            /\ SM_local_async_membership = empty_membership
            /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive = FALSE
            /\ SM_num_stable_cycles = 0
            /\ SM_num_unstable_cycles = 0
            /\ SM_current_priority = 1
            /\ sm_message_in = [ch \in TYPE_CM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
           
            /\ SM_Priority_Init
            
            

\* Named guarded transition. 
SM_Trans_POWER_UP_1 == 
            /\ SM_state = SM_POWER_UP \* Guard
            /\ sm_poweron_timeout = FALSE \* Guard
            /\ sm_sleep_timeout = FALSE \* Guard
            
            /\ SM_state' = SM_POWER_UP \* Action
            
            /\ UNCHANGED << 
                sm_message_out, 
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
                all_CM_vars                 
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED << 
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_CM_vars               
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED << 
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars               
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ \E x \in BOOLEAN : flood_receive' = x    
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars               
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
            /\ sm_message_out' =  [ch \in TYPE_CM_ids |-> empty_message] 
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars               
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars                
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE   
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars               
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_INTEGRATE_2 ==
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_ca = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >> 
            
SM_Trans_INTEGRATE_3 ==      
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ (cs_ignore_states_ignore \/ 
                    (cs_ignore_states_in /\ 
                        ~((best_in_message.msg_type = integration) 
                            /\ (mem2nat(best_in_message.membership_new) >= sm_integrate_to_sync_threshold))))
            /\ SM_local_timer = 0
            
            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = sm_coldstart_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> coldstart_message[SM_default_priority]]
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            

SM_Trans_INTEGRATE_4 == 
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_in
            /\ best_in_message.msg_type = integration
            /\ mem2nat(best_in_message.membership_new) >= sm_integrate_to_sync_threshold
            
            /\ SM_state' = SM_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[sm_receive_int]
            /\ SM_local_integration_cycle' = best_in_message.integration_cycle
            /\ SM_local_sync_membership' = best_in_message.membership_new
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> current_async[id]]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
             
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
            
SM_Trans_INTEGRATE_5 ==         
            /\ SM_state = SM_INTEGRATE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer > 0
            /\ (cs_ignore_states_ignore \/ 
                (cs_ignore_states_in /\ 
                    ~((best_in_message.msg_type = integration) /\   
                        (mem2nat(best_in_message.membership_new) >= sm_integrate_to_sync_threshold))))
            
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = decrement_timer[SM_local_timer]
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]  
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_UNSYNC_2 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_unsync_ca = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED << 
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>        
            
SM_Trans_UNSYNC_3 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_unsync_cs = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED << 
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_UNSYNC_4 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ unsync_in = TRUE
            /\ (best_in_message.msg_type = integration /\ mem2nat(best_in_message.membership_new) >= sm_unsync_to_tentative_threshold /\
                mem2nat(best_in_message.membership_new) < sm_unsync_to_sync_threshold)

            /\ SM_state' = SM_TENTATIVE_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[sm_receive_int]
            /\ SM_local_integration_cycle' = best_in_message.integration_cycle
            /\ SM_local_sync_membership' = best_in_message.membership_new
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_UNSYNC_5 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ unsync_in = TRUE
            /\ (best_in_message.msg_type = integration /\ mem2nat(best_in_message.membership_new) >= sm_unsync_to_sync_threshold)        

            /\ SM_state' = SM_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[sm_receive_int] 
            /\ SM_local_integration_cycle' = best_in_message.integration_cycle
            /\ SM_local_sync_membership' = best_in_message.membership_new
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_UNSYNC_6 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer > 0
            /\ (unsync_ignore \/
                    (unsync_in /\ ( ~(best_in_message.msg_type = integration) \/ (mem2nat(best_in_message.membership_new) < sm_unsync_to_sync_threshold /\
                         mem2nat(best_in_message.membership_new) < sm_unsync_to_tentative_threshold))))

            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = decrement_timer[SM_local_timer]
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>
            
SM_Trans_UNSYNC_7 ==
            /\ SM_state = SM_UNSYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_timer = 0
            /\ (unsync_ignore \/
                    (unsync_in /\ (~ (best_in_message.msg_type = integration) \/ (mem2nat(best_in_message.membership_new) < sm_unsync_to_sync_threshold /\ 
                        mem2nat(best_in_message.membership_new) < sm_unsync_to_tentative_threshold))))

            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = sm_coldstart_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> coldstart_message[SM_default_priority]]
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0          

            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>     
                
SM_Trans_FLOOD_2 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_unsync_cs = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE 
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>      
            
SM_Trans_FLOOD_3 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = FALSE
            /\ SM_local_timer > 0
            /\ (wait_flood_unsync_cs = FALSE \/ wait_flood_ignore = TRUE)
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = SM_local_timer - 1
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                flood_receive,
                sm_master_id,
                all_CM_vars              
                >> 
            
SM_Trans_FLOOD_4 ==          
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = FALSE
            /\ SM_local_timer = 0   
            /\ (wait_flood_unsync_cs = FALSE \/ wait_flood_ignore = TRUE) 

            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = 1
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> coldstart_ack_message[SM_default_priority]]
            /\ flood_receive' = TRUE
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
SM_Trans_FLOOD_5 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer = 0  
            /\ wait_flood_unsync_ca = TRUE

            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
SM_Trans_FLOOD_6 ==
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer = 0 
            /\ wait_flood_ignore = TRUE
            
            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = sm_coldstart_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE  
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                


SM_Trans_FLOOD_7 == 
            /\ SM_state = SM_FLOOD
            /\ sm_sleep_timeout = FALSE
            /\ flood_receive = TRUE
            /\ SM_local_timer > 0 
            /\ (wait_flood_unsync_cs = FALSE \/ wait_flood_ignore = TRUE)
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = SM_local_timer - 1
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >> 


SM_Trans_WAIT_4_CYCLE_START_CS_2 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_unsync_cs = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
SM_Trans_WAIT_4_CYCLE_START_CS_3 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_unsync_ca = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
            
SM_Trans_WAIT_4_CYCLE_START_CS_4 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE
            /\ wait_flood_ignore = TRUE
            /\ SM_local_timer > 0
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = SM_local_timer - 1
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
SM_Trans_WAIT_4_CYCLE_START_CS_5 ==
            /\ SM_state = SM_WAIT_4_CYCLE_START_CS
            /\ sm_sleep_timeout = FALSE 
            /\ wait_flood_ignore = TRUE
            /\ SM_local_timer = 0
            
            /\ SM_state' = SM_TENTATIVE_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> [
                                        priority |-> SM_default_priority,
                                        msg_type |-> integration,
                                        integration_cycle |-> 0,
                                        membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                        ]
                               ]
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>   
            
            
SM_Trans_TENTATIVE_SYNC_2 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE            
            /\ cs_ignore_states_ca = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]  
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                     
      
            
SM_Trans_TENTATIVE_SYNC_3 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE            
            /\ cs_ignore_states_cs = TRUE            
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]  
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>             
            
 
SM_Trans_TENTATIVE_SYNC_4 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE 
            /\ cs_ignore_states_in = TRUE
            /\ inctime[SM_local_clock] = sm_dispatch_int
 
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_integration_cycle' = inc_integration_cycle[SM_local_integration_cycle]
            
            \* ********
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> [
                                        priority |-> SM_default_priority,
                                        msg_type |-> integration,
                                        integration_cycle |-> inc_integration_cycle[SM_local_integration_cycle],
                                        membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                        ]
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
                all_CM_vars              
                >>                                
                           
                           
SM_Trans_TENTATIVE_SYNC_5 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE   
            /\ cs_ignore_states_in = TRUE
            /\ SM_local_clock = sm_receive_int                        

            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_sync_membership' = IF best_in_message.msg_type = integration 
                                            THEN max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new 
                                            ELSE empty_membership
            /\ SM_local_timer' = IF mem2nat(SM_local_sync_membership') >= sm_tentative_to_sync_threshold 
                                     THEN 0 
                                     ELSE sm_restart_timeout
            /\ SM_state' = IF mem2nat(SM_local_sync_membership') >= sm_tentative_to_sync_threshold
                                THEN SM_SYNC 
                                ELSE SM_UNSYNC        
            /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_integration_cycle,
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                   
            
            
SM_Trans_TENTATIVE_SYNC_6 ==          
            /\ SM_state = SM_TENTATIVE_SYNC
            /\ sm_sleep_timeout = FALSE   
            /\ (cs_ignore_states_ignore = TRUE \/ cs_ignore_states_in = TRUE)
            /\ inctime[SM_local_clock] /= sm_dispatch_int
            /\ SM_local_clock /= sm_receive_int
            
            /\ SM_state' = SM_TENTATIVE_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_num_stable_cycles,
                SM_local_sync_membership,
                SM_local_integration_cycle,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0   
        
            /\ UNCHANGED <<   
                SM_current_priority,  
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>          
      
      
SM_Trans_SYNC_2 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_ca = TRUE
            
            /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
            /\ SM_local_timer' = sm_ca_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>              
        
        
SM_Trans_SYNC_3 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_cs = TRUE
            
            /\ SM_state' = SM_FLOOD
            /\ SM_local_timer' = sm_cs_offset_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>              
        
        
SM_Trans_SYNC_4 ==   
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_in = TRUE
            /\ SM_local_clock = sm_receive_int
            /\ best_in_message.msg_type = integration
            /\ mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) >= sm_sync_to_sync_threshold 
          
            /\ SM_state' = IF SM_num_stable_cycles >= num_stable_cycles THEN SM_STABLE ELSE SM_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_sync_membership' = max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new
            /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = IF SM_num_stable_cycles=max_integration_cycle THEN 0 ELSE SM_num_stable_cycles+1
            /\ SM_num_unstable_cycles' = IF SM_state' = SM_STABLE THEN 0 ELSE SM_num_unstable_cycles
         
            /\ UNCHANGED <<  
                SM_current_priority, 
                flood_receive,
                SM_default_priority,
                SM_local_integration_cycle,
                sm_master_id,
                all_CM_vars              
                >>           
         
      
SM_Trans_SYNC_5 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ cs_ignore_states_in = TRUE
            /\ SM_local_clock = sm_receive_int
            /\ best_in_message.msg_type = integration
            /\ mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) < sm_sync_to_sync_threshold
            /\ mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) > 0
            /\ SM_num_unstable_cycles = num_unstable_cycles
            
            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = sm_restart_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                flood_receive,
                SM_default_priority,
                SM_local_sync_membership,
                SM_local_async_membership,
                sm_master_id,
                all_CM_vars              
                >>                
        
        
SM_Trans_SYNC_6 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ (cs_ignore_states_ignore = TRUE \/ (cs_ignore_states_in /\
                    (mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) = 0 \/ best_in_message.msg_type /= integration))) 
            /\ SM_num_unstable_cycles = num_unstable_cycles
            
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = sm_restart_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                flood_receive,
                SM_default_priority,
                SM_local_sync_membership,
                SM_local_async_membership,                
                sm_master_id,
                all_CM_vars              
                >>              
        
        
SM_Trans_SYNC_7 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ (cs_ignore_states_ignore \/ 
                    (cs_ignore_states_in /\
                        (mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) < sm_sync_to_sync_threshold \/ best_in_message.msg_type /= integration)))  
            /\ SM_num_unstable_cycles < num_unstable_cycles
    
            /\ SM_state' = SM_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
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
                all_CM_vars              
                >> 


SM_Trans_SYNC_8 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ (cs_ignore_states_ignore = TRUE \/ cs_ignore_states_in = TRUE)
            /\ mem2nat(SM_local_async_membership) < sm_sync_to_unsync_threshold_async
            /\ mem2nat(SM_local_async_membership) < mem2nat(SM_local_sync_membership)
    
            /\ SM_state' = SM_SYNC
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_integration_cycle' = inc_integration_cycle[SM_local_integration_cycle]
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> [
                                            priority |-> SM_default_priority,
                                            msg_type |-> integration,
                                            integration_cycle |-> inc_integration_cycle[SM_local_integration_cycle],
                                            membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                            ]
                                   ]   
                                   
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_local_sync_membership,
                SM_local_timer,
                flood_receive,
                SM_num_unstable_cycles,
                SM_num_stable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                                                           


SM_Trans_SYNC_9 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ (cs_ignore_states_ignore = TRUE \/ cs_ignore_states_in = TRUE)
            /\ inctime[SM_local_clock] = sm_dispatch_int
            /\ (mem2nat(SM_local_async_membership) >= sm_sync_to_unsync_threshold_async \/
                    mem2nat(SM_local_async_membership) >= mem2nat(SM_local_sync_membership))
            
            /\ SM_state' = SM_UNSYNC
            /\ SM_local_timer' = sm_listen_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_async_membership,
                SM_local_sync_membership,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                 
            
        
SM_Trans_SYNC_10 ==
            /\ SM_state = SM_SYNC
            /\ sm_sleep_timeout = FALSE
            /\ (cs_ignore_states_ignore = TRUE \/ cs_ignore_states_in = TRUE)
            /\ (inctime[SM_local_clock] /= sm_dispatch_int) /\ (SM_local_clock /= sm_receive_int)
            
            /\ SM_state' = SM_SYNC
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_local_integration_cycle,
                SM_local_sync_membership,
                SM_num_stable_cycles,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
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
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0  
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_num_unstable_cycles,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                  
            
        
SM_Trans_STABLE_2 ==     
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime[SM_local_clock] = sm_dispatch_int
            /\ mem2nat(SM_local_async_membership) < sm_stable_to_unsync_threshold_async
            /\ mem2nat(SM_local_async_membership) < mem2nat(SM_local_sync_membership)
       
            /\ SM_state' = SM_STABLE
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_integration_cycle' = inc_integration_cycle[SM_local_integration_cycle]
            /\ SM_local_async_membership'  = [id \in TYPE_SM_ids |-> current_async[id] = TRUE]
            /\ SM_num_stable_cycles' = 0                    
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> [
                                            priority |-> SM_default_priority,
                                            msg_type |-> integration,
                                            integration_cycle |-> inc_integration_cycle[SM_local_integration_cycle],
                                            membership_new |-> [member_id \in TYPE_SM_ids |-> member_id = sm_master_id] \* ********
                                            ]
                                   ]  
                                   
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_sync_membership,
                SM_local_timer,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                                        
                                   
                               
SM_Trans_STABLE_3 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime[SM_local_clock] = sm_dispatch_int
            /\ (mem2nat(SM_local_async_membership) >= sm_stable_to_unsync_threshold_async \/
                    mem2nat(SM_local_async_membership) >= mem2nat(SM_local_sync_membership))
                    
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = sm_listen_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_num_stable_cycles' = 0
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<  
                SM_current_priority,  
                SM_local_async_membership,
                SM_local_sync_membership,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                 
            
        
SM_Trans_STABLE_4 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ inctime[SM_local_clock] /= sm_dispatch_int
            /\ SM_local_clock /= sm_receive_int
            
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ SM_num_stable_cycles' = 0
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
            /\ UNCHANGED <<   
                SM_current_priority, 
                SM_state,
                SM_local_integration_cycle,
                SM_local_sync_membership,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                 
            
            
        
SM_Trans_STABLE_5 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ best_in_message.msg_type = integration
            /\ mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) >= sm_stable_to_sync_threshold
            
            /\ SM_state' = SM_STABLE
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ SM_local_sync_membership' = max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new
            /\ SM_local_async_membership' = [id \in TYPE_SM_ids |-> SM_local_async_membership[id] = TRUE \/ current_async[id] = TRUE]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0       
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_local_integration_cycle,
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                 
            
        
SM_Trans_STABLE_6 ==
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles = num_unstable_cycles
            /\ (mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) < sm_stable_to_sync_threshold \/ 
                    best_in_message.msg_type /= integration \/
                    cs_ignore_states_ignore \/
                    (coldstart_ack_pending /\ SM_coldstart_ack_priority>SM_integration_priority))   
        
            /\ SM_state' = SM_INTEGRATE
            /\ SM_local_timer' = sm_listen_timeout
            /\ SM_local_clock' = 0
            /\ SM_local_integration_cycle' = 0
            /\ SM_local_sync_membership' = empty_membership
            /\ SM_local_async_membership' = empty_membership
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            /\ SM_num_stable_cycles' = 0
            
            /\ UNCHANGED <<  
                SM_current_priority, 
                SM_num_unstable_cycles,
                flood_receive,
                SM_default_priority,
                sm_master_id,
                all_CM_vars              
                >>                 
        
        
        
SM_Trans_STABLE_7 ==       
            /\ SM_state = SM_STABLE
            /\ sm_sleep_timeout = FALSE
            /\ SM_local_clock = sm_receive_int
            /\ SM_num_unstable_cycles < num_unstable_cycles
            /\ (mem2nat(max_message(sm_message_in, SM_local_integration_cycle,SM_integration_priority).membership_new) < sm_stable_to_sync_threshold \/ 
                    best_in_message.msg_type /= integration \/
                    cs_ignore_states_ignore \/
                    (coldstart_ack_pending /\ SM_coldstart_ack_priority>SM_integration_priority))
            
            /\ SM_state' = SM_STABLE
            /\ SM_local_timer' = 0
            /\ SM_local_clock' = inctime[SM_local_clock]
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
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
                all_CM_vars              
                >>                 
           
       
SM_Trans_ELSE ==
            /\ SM_state' = SM_state
            /\ sm_message_out' = [ch \in TYPE_CM_ids |-> empty_message] 
            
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
                all_CM_vars              
                >>                 
            

\* -----

SM_Next_State == 
            /\ (
                \/ SM_Trans_POWER_UP_1
                \/ SM_Trans_POWER_UP_2
                \/ SM_Trans_POWER_UP_3
                \/ SM_Trans_POWER_UP_4
                \/ SM_Trans_POWER_UP_5
                \/ SM_Trans_POWER_UP_6
                \/ SM_Trans_POWER_UP_7
                \/ SM_Trans_POWER_UP_8
                \/ SM_Trans_POWER_UP_9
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
                \/ SM_Trans_ELSE
                )
            /\ SM_Priority_Next









\* -----------------------------------------------------


\* TypeOK is the type invariant. Asserts that the value of each variable is valid.
TypeOK ==   /\ max_SM \in 0..6
            /\ max_channels \in 0..6 
            /\ SM_current_priority \in TYPE_SM_priority
            /\ SM_new_priority \in TYPE_SM_priority
            /\ sm_sleep_timeout \in BOOLEAN
            /\ SM_state \in TYPE_SM_states
            /\ SM_local_clock \in TYPE_time
            /\ SM_local_integration_cycle \in TYPE_integration_cycles
            /\ SM_local_async_membership \in TYPE_membership
            /\ SM_local_timer \in TYPE_timer
            /\ SM_num_stable_cycles \in 0..num_stable_cycles
            /\ SM_num_unstable_cycles \in 0..num_unstable_cycles
            /\ flood_receive \in BOOLEAN
            /\ coldstart_ack_pending \in BOOLEAN
            /\ coldstart_pending \in BOOLEAN
            /\ current_async \in TYPE_membership
            /\ SM_integration_priority \in TYPE_SM_priority
            /\ SM_coldstart_priority \in TYPE_SM_priority
            /\ SM_coldstart_ack_priority \in TYPE_SM_priority
            /\ cs_ignore_states_ca \in BOOLEAN
            /\ cs_ignore_states_cs \in BOOLEAN
            /\ cs_ignore_states_in \in BOOLEAN
            /\ cs_ignore_states_ignore \in BOOLEAN
            /\ wait_flood_unsync_ca \in BOOLEAN
            /\ wait_flood_unsync_cs \in BOOLEAN
            /\ wait_flood_ignore \in BOOLEAN
            /\ unsync_in \in BOOLEAN
            /\ unsync_ignore \in BOOLEAN
            \* ****Need to flesh out and include all variables, function outputs, etc.






=============================================================================
\* Modification History
\* Last modified Wed Apr 08 15:06:53 MDT 2026 by chase
\* Created Wed Mar 25 20:53:10 MDT 2026 by chase