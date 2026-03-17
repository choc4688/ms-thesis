------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers

\* Define types separately in the .cfg file, then use TypeOK to assign variables to specific types



VARIABLES max_SM, max_channels


\* SM Definitions

CONSTANTS start_SM_INTEGRATE, start_SM_UNSYNC, start_SM_FLOOD, start_SM_WAIT_4_CYCLE_START_CS, start_SM_TENTATIVE_SYNC, start_SM_SYNC, start_SM_STABLE 


CONSTANT TYPE_SM_states
TYPE_SM_ids == 1..max_SM
TYPE_SM_number == 0..max_SM
TYPE_SM_priority == 0..2

CONSTANT TYPE_time
CONSTANT TYPE_timer
CONSTANT TYPE_integration_cycles
CONSTANT TYPE_membership
CONSTANT TYPE_message

CONSTANT integration_cycle_duration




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
\* Last modified Wed Mar 04 21:05:20 MST 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase
