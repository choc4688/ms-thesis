------------------------------ MODULE Utility ------------------------------

EXTENDS Integers

CONSTANTS max_SM, max_channels
TYPE_CM_ids == 1..max_channels
TYPE_CM_priority == 1..2

TYPE_SM_ids == 1..max_SM
TYPE_SM_number == 0..max_SM
TYPE_SM_priority == 0..2 \* 0 is a special priority, used to denote absence of a particular message




CONSTANT integration_cycle_duration
max_timer == 25 * integration_cycle_duration
CONSTANT max_integration_cycle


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


CONSTANTS quiet, coldstart, coldstart_ack, integration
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


max_transparent_messages == max_integration_cycle + 2
TYPE_transparent_messages == 0..max_transparent_messages - 1
coldstart_index == max_transparent_messages - 2
coldstart_ack_index == max_transparent_messages - 1




\* SM Module-------------------------------------------------

CONSTANT sm_dispatch_int \* Time when integration message will be dispatched by SM
CONSTANT sm_receive_int \* Time when integration message will be received by SM

        


\*SM FUNCTIONS

\*----------------------------------------------------------------------------------------------------------------------------------------------
\* Functions to compute the number of SMs in agreement in a membership vector

mem2natWithIndex [
    a_membership \in TYPE_membership,
    idx \in TYPE_SM_ids
] ==
    IF idx = max_SM THEN  
      IF a_membership[idx] THEN 1 ELSE 0
    ELSE
      LET
        count == mem2natWithIndex[a_membership, idx+1]
      IN
        IF a_membership[idx] THEN 1+count ELSE count


mem2nat[
    a_membership \in TYPE_membership
] ==
    LET
        count == mem2natWithIndex[a_membership, 2]
    IN
        IF a_membership[1] 
        THEN 1+count 
        ELSE count

\*----------------------------------------------------------------------------------------------------------------------------------------------
   

=============================================================================
\* Modification History
\* Last modified Wed Mar 25 23:42:04 MDT 2026 by chase
\* Created Wed Mar 25 21:05:02 MDT 2026 by chase
