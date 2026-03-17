------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers

\* Define types separately in the .cfg file, then use TypeOK to assign variables to specific types



CONSTANTS max_SM, max_channels
TYPE_CM_ids == 1..max_channels
TYPE_CM_priority == 1..2


\* SM Definitions

CONSTANTS start_SM_INTEGRATE, start_SM_UNSYNC, start_SM_FLOOD, start_SM_WAIT_4_CYCLE_START_CS, start_SM_TENTATIVE_SYNC, start_SM_SYNC, start_SM_STABLE 


CONSTANT integration_cycle_duration
max_timer == 25 * integration_cycle_duration
CONSTANT max_integration_cycle

\* SM threshold values (High Integrity and 2 Fault Tolerance case)
CONSTANT sm_integrate_to_sync_threshold
sm_integrate_to_wait_threshold == max_SM
CONSTANT sm_unsync_to_sync_threshold
sm_unsync_to_tentative_threshold == max_SM
CONSTANT sm_tentative_to_sync_threshold
CONSTANT sm_sync_to_unsync_threshold_async
CONSTANT sm_sync_to_sync_threshold
CONSTANT sm_stable_to_unsync_threshold_async
CONSTANT sm_stable_to_sync_threshold 


CONSTANT sm_dispatch_int \* Time when integration message will be dispatched by SM
CONSTANT sm_receive_int \* Time when integration message will be received by SM
CONSTANT num_stable_cycles \* Number of stable integration cycles required for transition to SM_STABLE state
CONSTANT num_unstable_cycles \* Number of unstable integration cycles required, before transition to SM_UNSYNC or SM_INTEGRATE state


sm_listen_timeout == 2 * integration_cycle_duration \* Timeout for SM_INTEGRATE state
sm_restart_timeout == 2 * integration_cycle_duration \* Timeout for SM_UNSYNC and SM_INTEGRATE states
sm_coldstart_timeout == 4 * integration_cycle_duration \* Timeout for SM_UNSYNC state
sm_priority_timeout == integration_cycle_duration - 1 \* Timeout for SM priority filter. The -1 ensures that SM priority is updated at completion of one integration cycle.
CONSTANT sm_cs_offset_timeout \* Timeout for SM_FLOOD state
CONSTANT sm_ca_offset_timeout \* Timeout for SM_WAIT_4_CYCLE_START_CS state



CONSTANTS SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE
TYPE_SM_states == {SM_POWER_UP, SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC, SM_SYNC, SM_STABLE}


TYPE_SM_ids == 1..max_SM
TYPE_SM_number == 0..max_SM
TYPE_SM_priority == 0..2 \* 0 is a special priority, used to denote absence of a particular message

TYPE_time == 0..(integration_cycle_duration-1)
TYPE_timer == 0..max_timer
TYPE_integration_cycles == 0..(max_integration_cycle-1)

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


\*coldstart_message == [
\*    priority |-> current_priority,
\*    msg_type |-> coldstart,
\*    integration_cycle |-> 0,
\*    membership_new |-> empty_membership
\*]
\*coldstart_ack_message == [
\*    priority |-> current_priority,
\*    msg_type |-> coldstart_ack,
\*    integration_cycle |-> 0,
\*    membership_new |-> empty_membership
\*]




\* SM Module-------------------------------------------------

\* **************COME BACK TO MESSAGES
\**************MAKE SURE TO ADD TO THE TYPEOK CHECKER
\* message_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM
\* message_out: ARRAY TYPE_CM_ids OF TYPE_message % Outgoing message to CM
\* VARIABLE best_in_message \* Highest priority integration message with the largest membership vector

VARIABLE message_in \* Incoming messages from CM
VARIABLE message_out \* Outgoing message to CM
VARIABLE best_in_message \* Highest priority integration message with the largest membership vector


\*INPUTS
VARIABLE SM_current_priority \* Current priority value from priority filter
VARIABLE sm_poweron_timeout \* Input from test_generator module. If true, then SM will poweron
VARIABLE sm_sleep_timeout \* Input from test_generator module. If true, then SM will go to sleep

\*OUTPUTS
VARIABLE SM_state
VARIABLE SM_local_clock
VARIABLE SM_local_integration_cycle
VARIABLE SM_local_async_membership \* SMs not in sync with myself
VARIABLE SM_local_sync_membership \*SMs in sync with myself
VARIABLE SM_new_priority \* New priority to which current priority should be updated


\*LOCAL
VARIABLE SM_local_timer
VARIABLE SM_num_stable_cycles \* Number of stable cycles encountered
VARIABLE SM_num_unstable_cycles \* Number of unstable cycles encountered
VARIABLE flood_receive 

VARIABLE coldstart_ack_pending  \* True if and only if a coldstart_ack message is received by the SM
VARIABLE coldstart_pending  \* True if and only if a coldstart message is received by the SM
VARIABLE current_async \* SMs not in sync with myself

VARIABLE SM_integration_priority \* Highest priority among all incoming integration messages
VARIABLE SM_coldstart_priority \* Highest priority among all incoming coldstart messages
VARIABLE SM_coldstart_ack_priority \* Highest priority among all incoming coldstart_ack messages

 \* Variables modeling non-deterministic reception order for messages from CMs
VARIABLE cs_ignore_states_ca \* Condition when coldstart_ack messages will be processed in states that ignore coldstart messages
VARIABLE cs_ignore_states_cs \* Condition when coldstart messages will be processed in states that ignore coldstart messages
VARIABLE cs_ignore_states_in \* Condition when integration messages will be processed in states that ignore coldstart messages
VARIABLE cs_ignore_states_ignore \* Condition when all messages will be ignored in states that ignore coldstart messages
VARIABLE wait_flood_unsync_ca \* Condition when coldstart_ack messages will be processed in states that do not ignore coldstart messages
VARIABLE wait_flood_unsync_cs \* Condition when coldstart messages will be processed in states that do not ignore coldstart messages
VARIABLE wait_flood_ignore \* Condition when all messages will be ignored in SM_WAIT_4_CYCLE_START_CS and SM_FLOOD states
VARIABLE unsync_in \* Condition when integration messages will be processed in SM_UNSYNC state
VARIABLE unsync_ignore \* Condition when all messages will be ignored in SM_UNSYNC state


\* <<...>> = Ordered tuple / sequence of elements
all_SM_vars == <<message_in, message_out, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_state, SM_local_clock, SM_local_integration_cycle, SM_local_async_membership,
                SM_local_sync_membership, SM_new_priority, SM_local_timer,
                SM_num_stable_cycles, SM_num_unstable_cycles, flood_receive,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>


SM_Init ==  /\ SM_state = SM_POWER_UP
            /\ SM_local_timer = 0
            /\ SM_local_clock = 0
            /\ SM_local_integration_cycle = 0
            /\ SM_local_sync_membership = empty_membership
            /\ SM_local_async_membership = empty_membership
            /\ message_out = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive = FALSE
            /\ SM_num_stable_cycles = 0
            /\ SM_num_unstable_cycles = 0
            \* Doesn't need 'UNCHANGED' since it's an initialization predicate, not a state transition
            

\* Named guarded transition. 
SM_Trans_POWER_UP_1 == 
            /\ SM_state = SM_POWER_UP \* Guard
            /\ sm_poweron_timeout = FALSE \* Guard
            /\ sm_sleep_timeout = FALSE \* Guard
            
            /\ SM_state' = SM_POWER_UP \* Action
            
            /\ UNCHANGED <<message_in, message_out, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout, SM_local_clock, SM_local_integration_cycle, SM_local_async_membership,
                SM_local_sync_membership, SM_new_priority, SM_local_timer,
                SM_num_stable_cycles, SM_num_unstable_cycles, flood_receive,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>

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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            /\ SM_num_stable_cycles' = 0
            /\ SM_num_unstable_cycles' = 0
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority, SM_num_stable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>
            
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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>
            
            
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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>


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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = TRUE     
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>   
            
            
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
            /\ message_out' =  [ch \in TYPE_CM_ids |-> empty_message] 
            /\ \E x \in BOOLEAN : flood_receive = x
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>
            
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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>
            
            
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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE  
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles, flood_receive,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>   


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
            /\ message_out' = [ch \in TYPE_CM_ids |-> empty_message]
            /\ flood_receive' = FALSE   
            
            /\ UNCHANGED <<message_in, best_in_message, 
                SM_current_priority, sm_poweron_timeout, sm_sleep_timeout,
                SM_new_priority,
                SM_num_stable_cycles, SM_num_unstable_cycles, flood_receive,
                coldstart_ack_pending, coldstart_pending, current_async,
                SM_integration_priority, SM_coldstart_priority, SM_coldstart_ack_priority,
                cs_ignore_states_ca, cs_ignore_states_cs, cs_ignore_states_in,
                cs_ignore_states_ignore, wait_flood_unsync_ca, wait_flood_unsync_cs,
                wait_flood_ignore, unsync_in, unsync_ignore>>      

\* End of transitions from SM_POWER_UP state





\* -----

SM_Next_State == 
            \/ SM_Trans_POWER_UP_1
            \/ SM_Trans_POWER_UP_2
            \/ SM_Trans_POWER_UP_3
            \/ SM_Trans_POWER_UP_4
            \/ SM_Trans_POWER_UP_5
            \/ SM_Trans_POWER_UP_6
            \/ SM_Trans_POWER_UP_7
            \/ SM_Trans_POWER_UP_8
            \/ SM_Trans_POWER_UP_9
            \* ... (Add on to this later)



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

            




=============================================================================
\* Modification History
\* Last modified Sun Mar 15 15:36:51 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase
