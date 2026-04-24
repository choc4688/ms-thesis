------------------------------ MODULE Utility ------------------------------

EXTENDS Integers, FiniteSets\*, Apalache

CONSTANTS 
    \* @type: Int;
    max_SM, 
    \* @type: Int;
    max_channels
TYPE_CM_ids == 1..max_channels
TYPE_CM_priority == 1..2

TYPE_SM_ids == 1..max_SM
TYPE_SM_number == 0..max_SM
TYPE_SM_priority == 0..2 \* 0 is a special priority, used to denote absence of a particular message




CONSTANT 
    \* @type: Int;
    integration_cycle_duration
max_timer == 25 * integration_cycle_duration
CONSTANT 
    \* @type: Int;
    max_integration_cycle


TYPE_time == 0..(integration_cycle_duration-1)
TYPE_timer == 0..max_timer
TYPE_integration_cycles == 0..(max_integration_cycle-1) 

decrement_timer[
    r \in TYPE_timer
] ==
    IF r = 0
    THEN 0
    ELSE r - 1
    
inc_integration_cycle[
    r \in TYPE_integration_cycles
] ==
    IF r = max_integration_cycle - 1
    THEN 0
    ELSE r + 1

inctime[
    r \in TYPE_time
] ==
    IF r = (integration_cycle_duration - 1)
    THEN 0
    ELSE r + 1



\*[S -> T]: Set of functions f with f[x] \in T for x \in S
TYPE_membership == [TYPE_SM_ids -> BOOLEAN]

\*[x \in S |-> e]: Function f such that f[x] = e for x \in S
empty_membership == [member_id \in TYPE_SM_ids |-> FALSE]
full_membership == [member_id \in TYPE_SM_ids |-> TRUE]


CONSTANTS 
\* @type: Str;
quiet, 
\* @type: Str;
coldstart, 
\* @type: Str;
coldstart_ack, 
\* @type: Str;
integration

TYPE_message_type == {quiet, coldstart, coldstart_ack, integration}

\* [h1: S1, ..., hn: Sn]: Set of all records with hi fields in Si
\* Like a struct definition
TYPE_message == [
    priority : TYPE_SM_priority,
    msg_type : TYPE_message_type,
    integration_cycle : TYPE_integration_cycles,
    membership_new : TYPE_membership
]

\* [h1 |-> e1, ..., hn |-> en]: The record whose hi field is ei
\* Like a struct instantiation
empty_message == [
    priority |-> 0,
    msg_type |-> quiet,
    integration_cycle |-> 0,
    membership_new |-> empty_membership
]


coldstart_message[
    curr_pri \in TYPE_SM_priority
] == [
    priority |-> curr_pri,
    msg_type |-> coldstart,
    integration_cycle |-> 0,
    membership_new |-> empty_membership
]

coldstart_ack_message[
    curr_pri \in TYPE_SM_priority
] == [
    priority |-> curr_pri,
    msg_type |-> coldstart_ack,
    integration_cycle |-> 0,
    membership_new |-> empty_membership
]

\* @typeAlias: TYPE_MESSAGE = { priority: Int, msg_type: Str, integration_cycle: Int, membership_new: Int -> Bool };

\* @type: Int;
max_transparent_messages == max_integration_cycle + 2

TYPE_transparent_messages == 0..max_transparent_messages - 1
\* @type: Int;
coldstart_index == max_transparent_messages - 2
\* @type: Int;
coldstart_ack_index == max_transparent_messages - 1




\* SM Module-------------------------------------------------

CONSTANT 
\* @type: Int;
sm_dispatch_int \* Time when integration message will be dispatched by SM
CONSTANT 
    \* @type: Int;
    sm_receive_int \* Time when integration message will be received by SM

        


\*SM FUNCTIONS
\*----------------------------------------------------------------------------------------------------------------------------------------------
\* Functions to compute the number of SMs in agreement in a membership vector


\*(* ------: (Int -> Bool, Int) => Int; *)
\*mem2natWithIndex [
\*    a_membership \in TYPE_membership,
\*    idx \in TYPE_SM_ids
\*] ==
\*    LET
\*        b1 == IF idx <= 1 /\ a_membership[1] THEN 1 ELSE 0
\*        b2 == IF idx <= 2 /\ a_membership[2] THEN 1 ELSE 0
\*        b3 == IF idx <= 3 /\ a_membership[3] THEN 1 ELSE 0
\*        b4 == IF idx <= 4 /\ a_membership[4] THEN 1 ELSE 0
\*        b5 == IF idx <= 5 /\ a_membership[5] THEN 1 ELSE 0
\*        b6 == IF idx <= 6 /\ a_membership[6] THEN 1 ELSE 0
\*    IN
\*        b1 + b2 + b3 + b4 + b5 + b6


(* @type: (Int -> Bool, Int) => Int; *)
mem2natWithIndex (a_membership, idx) == 
    LET
        b1 == IF idx <= 1 /\ a_membership[1] THEN 1 ELSE 0
\*        b2 == IF idx <= 2 /\ a_membership[2] THEN 1 ELSE 0
\*        b3 == IF idx <= 3 /\ a_membership[3] THEN 1 ELSE 0
\*        b4 == IF idx <= 4 /\ a_membership[4] THEN 1 ELSE 0
\*        b5 == IF idx <= 5 /\ a_membership[5] THEN 1 ELSE 0
\*        b6 == IF idx <= 6 /\ a_membership[6] THEN 1 ELSE 0
    IN
        b1 \*+ b2 + b3 + b4 + b5 + b6



\*mem2natWithIndex [
\*    a_membership \in TYPE_membership,
\*    idx \in TYPE_SM_ids
\*] ==
\*    IF idx = max_SM THEN  
\*      IF a_membership[idx] THEN 1 ELSE 0
\*    ELSE
\*      LET
\*        count == mem2natWithIndex[a_membership, idx+1]
\*      IN
\*        IF a_membership[idx] THEN 1+count ELSE count

        
\* @type: (Int -> Bool) => Int;     
mem2nat(a_membership) ==
    LET
        count == mem2natWithIndex(a_membership, 2)
    IN
        IF a_membership[1] 
        THEN 1+count 
        ELSE count

\*----------------------------------------------------------------------------------------------------------------------------------------------
   

=============================================================================
\* Modification History
\* Last modified Wed Apr 08 15:50:58 MDT 2026 by chase
\* Created Wed Mar 25 21:05:02 MDT 2026 by chase