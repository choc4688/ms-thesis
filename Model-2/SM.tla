----------------------- MODULE SM -----------------------

(*========================================================================================================================================================
 Performance Notes
 
 1. In-line operators '==' are more performant in Apalache than CONSTANTS.****(Verify source)*****
  
========================================================================================================================================================*)



(*========================================================================================================================================================
 Assumptions and Limitations of Model
 ------------------------------------
 
 1. For the S3 configuration of TTE, Sync Masters (SMs) only communicate directly to one CM. Cross-Lane sync traffic is limited to be between
    Compression Masters (CMs) to other CMs. Only one link / channel is needed for the S3 SM model.
 2. Messages are sent between devices instantaneously. There are no transmission or processing delays in this model.
    -Because of this, the "null_pcf" defined in the Utility module is used to indicate the absence of a PCF on the communication channel.
 3. All transitions that use a timeout for their guard condition can have the timeout portion of the guard removed.
    -This allows the model checker to check all possible message timing interleavings and relations of timeouts relative to each other.
        -As an approach, if there are certain relations of timeouts that are not valid to the specification, the counterexample traces for liveness
         properties can be used to adjust the model to incorporate these relations.
        -The goal is to start with all interleavings and downscope rather than start with a constrained scope that may miss possible valid interleavings.
    -Many timeout values in sections 11.4.1 and 11.4.2 of SAE AS6802 do not have constraints or the constraints are to handle transmission time,
     which is not modeled here.
 4. This model only captures the behavior of Standard Integrity Sync Masters. High Integrity Sync Masters are not used in S3.
 
 
  
========================================================================================================================================================*)





(*========================================================================================================================================================
 Utility
 -------
 Contains definitions for the different PCF types (CS, CA, IN).
========================================================================================================================================================*)
EXTENDS Utility
 


\* -----Enumeration of valid SM States (set to Apalache Type 'Str' at the topology-level)------
CONSTANTS SM_INTEGRATE, SM_UNSYNC, SM_FLOOD, SM_WAIT_4_CYCLE_START_CS, SM_TENTATIVE_SYNC,
          SM_SYNC, SM_STABLE, SM_WAIT_4_CYCLE_START
\* --------------------------------------------------------------------------------------------


\* -----Enumeration of valid synchronous operation sub-states (set to Apalache Type 'Str' at the topology-level)------
CONSTANTS smc_async_eval_pit, sm_dispatch_pit, smc_sync_eval_pit, smc_clock_corr_pit
\* -------------------------------------------------------------------------------------------------------------------



\* -----SM Threshold Values (set in the top-level .cfg file)-----------------------------------
CONSTANTS sm_integrate_to_sync_threshold, 
          sm_integrate_to_wait_threshold, 
          sm_wait_threshold_async, 
          sm_unsync_to_sync_threshold, 
          sm_unsync_to_tentative_threshold, 
          sm_tentative_sync_threshold_async, 
          sm_tentative_sync_threshold_sync, 
          sm_tentative_to_sync_threshold, 
          sm_sync_threshold_async,
          sm_sync_threshold_sync, 
          sm_stable_threshold_async, 
          sm_stable_threshold_sync
\* --------------------------------------------------------------------------------------------


\* -----Value when entering sync'd operation (set in the top-level .cfg file)------------------
\* (See page 44 of SAE AS6802 and Transition 1 in Table X.4)
CONSTANT local_integration_cycle_preconfigured
\* --------------------------------------------------------------------------------------------

\* Variables used by the SM in the transition tables (X.1 - X.8) in SAE AS6802
VARIABLES
SM_state,
SM_sync_op_substate,
RX_PCF,
TX_PCF,
local_integration_cycle,
local_sync_membership,
local_async_membership,
flood_receive,
closed_window,
stable_cycle_counter

\* Variables used for Asynchronous Clique Detection (Section 8.2, page 51)
VARIABLES
local_async_membership_0,
local_async_membership_1

\* Static parameters to be passed down to this instance
VARIABLES
sm_sync_domain,
sm_sync_priority,
vars_from_other_devices,
max_integration_cycle


\* ------Groupings of variables that are unchanged in some transitions-------
sm_flood_specific_vars == <<flood_receive, closed_window>>
\* --------------------------------------------------------------------------




(*========================================================================================================================================================
SM_INTEGRATE State Transitions
------------------------------
Reference: Section 9.2.1 and Table X.1 in SAE AS6802
========================================================================================================================================================*)

\* NOTE: "Timeout" Transition
SM_INTEGRATE_Transition_1 == 
    \* Transition Guard
    /\ SM_state = SM_INTEGRATE
    \* Variable Updates
    /\ SM_state' = SM_UNSYNC
    /\ TX_PCF' = coldstart_pcf_uncompressed(sm_sync_domain, sm_sync_priority)
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>
    

SM_INTEGRATE_Transition_2 ==
    \* Transition Guard
    /\ SM_state = SM_INTEGRATE
    /\ RX_PCF.pcf_type = CA
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>
    
    
SM_INTEGRATE_Transition_3 ==
    \* Transition Guard
    /\ SM_state = SM_INTEGRATE
    /\ RX_PCF.pcf_type = INTE
    /\ (RX_PCF.pcf_membership_new >= sm_integrate_to_wait_threshold /\ RX_PCF.pcf_membership_new < sm_integrate_to_sync_threshold)
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = RX_PCF.pcf_integration_cycle
    /\ local_sync_membership' = RX_PCF.pcf_membership_new
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>
    

SM_INTEGRATE_Transition_4 ==
    \* Transition Guard
    /\ SM_state = SM_INTEGRATE
    /\ RX_PCF.pcf_type = INTE
    /\ RX_PCF.pcf_membership_new >= sm_integrate_to_sync_threshold
    \* Variable Updates
    /\ SM_state' = SM_SYNC
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = RX_PCF.pcf_integration_cycle
    /\ local_sync_membership' = RX_PCF.pcf_membership_new
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>
    
    
(*========================================================================================================================================================
SM_UNSYNC State Transitions
---------------------------
Reference: Section 9.2.3 and Table X.2 in SAE AS6802
========================================================================================================================================================*)

\* NOTE: "Timeout" Transition
SM_UNSYNC_Transition_1 ==
    \* Transition Guard
    /\ SM_state = SM_UNSYNC
    \* Variable Updates
    /\ SM_state' = SM_UNSYNC
    /\ TX_PCF' = coldstart_pcf_uncompressed(sm_sync_domain, sm_sync_priority)
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>    
    

SM_UNSYNC_Transition_2 ==
    \* Transition Guard
    /\ SM_state = SM_UNSYNC
    /\ RX_PCF.pcf_type = CS
    \* Variable Updates
    /\ SM_state' = SM_FLOOD
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = FALSE
    /\ closed_window' = FALSE
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, stable_cycle_counter>> 
    
    
SM_UNSYNC_Transition_3 ==
    \* Transition Guard
    /\ SM_state = SM_UNSYNC
    /\ RX_PCF.pcf_type = CA
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 1
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>     


SM_UNSYNC_Transition_4 ==
    \* Transition Guard
    /\ SM_state = SM_UNSYNC
    /\ RX_PCF.pcf_type = INTE
    /\ RX_PCF.pcf_membership_new >= sm_unsync_to_sync_threshold
    \* Variable Updates
    /\ SM_state' = SM_SYNC
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = RX_PCF.pcf_integration_cycle
    /\ local_sync_membership' = RX_PCF.pcf_membership_new
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>     
    

SM_UNSYNC_Transition_5 ==
    \* Transition Guard
    /\ SM_state = SM_UNSYNC
    /\ RX_PCF.pcf_type = INTE
    /\ (RX_PCF.pcf_membership_new < sm_unsync_to_sync_threshold /\ RX_PCF.pcf_membership_new >= sm_unsync_to_tentative_threshold)
    \* Variable Updates
    /\ SM_state' = SM_TENTATIVE_SYNC
    /\ SM_sync_op_substate' = smc_async_eval_pit
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = RX_PCF.pcf_integration_cycle
    /\ local_sync_membership' = RX_PCF.pcf_membership_new
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>     


(*========================================================================================================================================================
SM_FLOOD State Transitions
--------------------------
Reference: Section 9.2.4 and Table X.3 in SAE AS6802
========================================================================================================================================================*)

\* NOTE: "Timeout" Transition
SM_FLOOD_Transition_1 ==
    \* Transition Guard
    /\ SM_state = SM_FLOOD
    /\ flood_receive = FALSE
    /\ closed_window = FALSE
    \* Variable Updates
    /\ SM_state' = SM_FLOOD
    /\ TX_PCF' = coldstart_ack_pcf_uncompressed(sm_sync_domain, sm_sync_priority)
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = TRUE
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, closed_window, stable_cycle_counter>>    
    
 
\* NOTE: "Timeout" Transition
SM_FLOOD_Transition_2 ==
    \* Transition Guard
    /\ SM_state = SM_FLOOD
    /\ flood_receive = TRUE
    /\ closed_window = FALSE    
    \* Variable Updates
    /\ SM_state' = SM_FLOOD
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ closed_window' = TRUE
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, flood_receive, stable_cycle_counter>>  


\* NOTE: "Timeout" Transition
SM_FLOOD_Transition_3 ==
    \* Transition Guard
    /\ SM_state = SM_FLOOD
    /\ flood_receive = TRUE
    /\ closed_window = TRUE
    \* Variable Updates
    /\ SM_state' = SM_UNSYNC
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = FALSE
    /\ closed_window' = FALSE
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, stable_cycle_counter>>      
    
    
SM_FLOOD_Transition_4 ==
    \* Transition Guard
    /\ SM_state = SM_FLOOD
    /\ RX_PCF.pcf_type = CS
    \* Variable Updates
    /\ SM_state' = SM_FLOOD
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = FALSE
    /\ closed_window' = FALSE    
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, stable_cycle_counter>> 
    

SM_FLOOD_Transition_5 ==
    \* Transition Guard
    /\ SM_state = SM_FLOOD
    /\ RX_PCF.pcf_type = CA
    /\ flood_receive = TRUE
    /\ closed_window = FALSE
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = FALSE
    /\ closed_window' = FALSE    
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, stable_cycle_counter>>            
    
    
(*========================================================================================================================================================
SM_WAIT_4_CYCLE_START_CS State Transitions
------------------------------------------
Reference: Section 9.2.5 and Table X.4 in SAE AS6802
========================================================================================================================================================*)

\* NOTE: "Timeout" Transition
SM_WAIT_4_CYCLE_START_CS_Transition_1 == 
    \* Transition Guard
    /\ SM_state = SM_WAIT_4_CYCLE_START_CS
    \* Variable Updates
    /\ SM_state' = SM_TENTATIVE_SYNC
    /\ SM_sync_op_substate' = smc_async_eval_pit
    /\ TX_PCF' = integration_pcf_uncompressed(sm_sync_domain, sm_sync_priority, ( local_integration_cycle + 1) % max_integration_cycle) \* Reference: Page 44

    /\ \E configured_value \in {0,1} : local_integration_cycle' = configured_value \* Reference: In-person discussion with TTTech-NA
                                                                                   \* This information is not in the SAE AS6802 standard
    
    /\ local_sync_membership' = 1
    /\ local_async_membership' = 0   
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>  


SM_WAIT_4_CYCLE_START_CS_Transition_2 == 
    \* Transition Guard
    /\ SM_state = SM_WAIT_4_CYCLE_START_CS
    /\ RX_PCF.pcf_type = CS
    \* Variable Updates
    /\ SM_state' = SM_FLOOD
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 0
    /\ local_async_membership' = 0
    \* SM_FLOOD-Specific Variable Updates
    /\ flood_receive' = FALSE
    /\ closed_window' = FALSE    
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, stable_cycle_counter>>     
    

SM_WAIT_4_CYCLE_START_CS_Transition_3 == 
    \* Transition Guard
    /\ SM_state = SM_WAIT_4_CYCLE_START_CS
    /\ RX_PCF.pcf_type = CA
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 1
    /\ local_async_membership' = 0
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>>     
    

(*========================================================================================================================================================
SM_TENTATIVE_SYNC State Transitions
------------------------------------------
Reference: Section 9.2.6 and Table X.5 in SAE AS6802
========================================================================================================================================================*)

SM_TENTATIVE_SYNC_Transition_1 ==   
    \* Transition Guard
    /\ SM_state = SM_TENTATIVE_SYNC
    /\ SM_sync_op_substate = smc_async_eval_pit
    /\ ***************(Calculate local_async_membership using '==' and use that here)**********************
    
    
    
    
    
    \*** (For picking up where I left off, create stages / micro steps within the TENTATIVE state. smc_async_eval_pit and sm_dispatch_pit appear the be the
    \*** same on the diagram tho???)
    \*** Then CA transition can happen at any point when CA is on RX_PCF, regardless of which microstep it is within TENTATIVE.
    
    
SM_TENTATIVE_SYNC_Transition_8 ==
    \* Transition Guard
    /\ SM_state = SM_TENTATIVE_SYNC
    /\ RX_PCF.pcf_type = CA
    \* Variable Updates
    /\ SM_state' = SM_WAIT_4_CYCLE_START_CS
    /\ TX_PCF' = null_pcf
    /\ local_integration_cycle' = 0
    /\ local_sync_membership' = 1
    /\ local_async_membership' = 0
    /\ stable_cycle_counter' = 0 
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, SM_sync_op_substate>>     
    
    



(*
========================================================================================================================================================
 Dev Notes (Construction Zone)
 -------------------------------------
 
 -Could it make sense to EXTEND SM rather than do instances? 
    -Would that improve performance that much?
    -Would it make my model more or less readable / easy to understand?
    
    
 -What are all the variables initialized to on power-on and entry into the INTEGRATE state?
    -Check again*** but didn't seem like this info was explicitly stated in the standard
    
 -Should the guard be checking local_sync_membership or RX_PCF.pcf_membership_new?
    -Does the SM update local_sync_membership first THEN use that value for the guard?
    -A bit of anbiguity in the transition descriptions in AS6802
        -Table says guard checks local_sync_membership
        -Description above table (like 9.2.1.1 for SM_INTEGRATE for example), say the check is for the RX_PCF.
    -I'm going with what the description says. I'm also assuming all entries in the Guard local_sync_membership for all
     transition tables are actually always referring to the RX_PCF pcf_membership_new field instead.
 
 -I'm adding in max_integration_cycle, not as a timeout, but so the pcf_integration_cycle can do modulo max_integration_cycle when incrementing.
    -It's part of making sure PCFs are only kept upon reception if the integration cycle matches*****
        -May need to add some additional checks for this actually****
        
 -Revisit 'SM_WAIT_4_CYCLE_START_CS_Transition_1'. Should the IN PCF being sent have its integration_cycle be set to:
    - (local_integration_cycle + 1) % max_integration_cycle, as specified on page 44 of SAE AS6802
    - OR local_integration_cycle_preconfigured, also as mentioned on page 44 of SAE AS6802
    - Should it be (local_integration_cycle + 1) or (local_integration_cycle_preconfigured + 1) or local_integration_cycle_preconfigured?
    
    -I'm going with what the spec says, which is that it's local_integration_cycle + 1 modulo max_cycle. So it should be 1 if no IN received and init value is 0.
    
    
    
    
    -Is local_integration_cycle set first or is the IN frame sent first? They appear concurrent in Table X.4.
 
        
 -*******NEED TO BUILD IN FAULT SUPPORT AS I GO THROUGH THIS********
 
 
 -Does smc_async_eval_pit have the same time as sm_dispatch_pit? Is it generally before sm_dispatch_pit?***************
    -On page 52, it says "For SMs and SCs the smc_async_eval_pit is immediately before the sm_dispatch_pit"
    
    -smc_sync_eval_pit is "immediately" after acceptance window around smc_scheduled_pit (page 50).
        -So smc_sync_eval_pit is earlier than smc_clock_corr_pit..... assuming clock_corr_delay is set correctly.....?
            -Intuitively, the clock_corr_delay / smc_clock_corr_pit need to be after the acceptance window to use the PCF clock value.
                -So I'm assuming it's after smc_sync_eval_pit, even though this relationship is unspecified (like many others)
                -It's /implied/ by the diagram.
                
                
 -So it goes: smc_async_eval_pit > sm_dispatch_pit > smc_sync_eval_pit > smc_clock_corr_pit (based on the above assumption)
 
 
 -When to initialize / set the SyncOp Substate in TENTATIVE to smc_async_eval_pit? 
    -When entering the TENTATIVE state? (Probably)
    -CA transition can happen in any substate as it's set up right now in my model
                
                
 -Need to remove the regular 'local_async_membership' if using the _0 and _1 vars instead*****
 
 -Async clique detection function monitors the communication links for out-of-schedule received PCFs
    -Out of schedule = PCFs with permanence_pits outside of any acceptance window, as well as PCFs inside the window but with the 
     wrong pcf_integration_cycle value (see page 51)
                
                
 -How should the reception of PCFs relative to the acceptance_window be modeled?
    -Necessary for async clique detection. 
    -Nondeterministically either within or outside?
    -Sub-states for the different points in time on a device?
    -Note that all main SM states up until now explicitly all set local_async_membership to 0. This is the first point where it can be non-zero / used.
    
    -What are all the states where async clique detection is running vs not running?
        -The clique detection service and clock sync service run in synchronous states only (SM_TENTATIVE, SM_SYNC, SM_STABLE)
        
    -So the first entry to TENTATIVE, async_membership should be zero. If still in TENTATIVE for the next integration cycle, then async clique detection
     needs to be checked.
    
    -Need to have local_async_membership updated at the end of EVERY synchronous state transition using clique detection service unless explicitly
     specified otherwise.
    -***NEED an additional transition state that takes priority over all other SM transitions (and maybe CM transitions as well???) to asynchronously react
        to any PCFs that are received at any state.
        -None of the synchronous transition tables have guards checking IN messages, they check for async/sync membership and assume IN frames are processed
         asynchronously in the background as they come in.*******
        -Need to make sure this guard is only enabled for different PCFs. So after a PCF gets processed, the the guard should not be enabled unless it's a
         different PCF that is received. Don't want to have this state permanently enabled when receiving the "laser beam" PCF from another device. 
            -...Or do we? We do not. Could have CM sending and not progressing possibly, like: *********
                - Then the IN processing transition could always be taken, stuck in a loop --> liveness properties fail
                - So for liveness properties, it has to be disabled unless RX_PCF changes..... right?******************
                    -Any scenarios where we would receive the same PCF twice in a row and need to respond to it for the async clique detection service?******
                        -Only if it crosses the boundary of local_async_membership[0] to local_async_membership[1] recording.
                        
                        -Are local_membership_async 0/1 reset to zero at the start of recording?
                            -Yes, implied by the Tables X.5 - X.8, at smc_async_eval_pit transitions, the next state var for local_async_membership is 0.
                            
                        -So any scenarios where we would receive the same PCF twice in a row and need to respond to it?
                            -******************* How about the SM can set its RX_PCF to null_pcf (or the variable representing the link to null_pcf) after "receiving"
                               so it doesn't process the same one twice? If CM sends an identical PCF AFTER RX_PCF has been handled and cleared, it will be accurate.
                                    -This works since it's a model. I was stuck on thinking a device shouldn't be able to modify its input / not wanting multiple
                                     drivers for the same IO, but that's not relevant for model checking in this case.
                                     
                        
                        -So the Solution:
                            -Have an IN-handling transition enabled any time the SM is in a synchronous state (TENTATIVE, SYNC, or STABLE) and the RX_PCF is
                             IN. Update local_async_membership (and maybe local_sync_membership?). Also update RX_PCF variable to be null_pcf. Ensure it's only
                             set again by CM to a non-null_pcf value when the CM transitions to a new state. If the PCF is from a prior transition, the null_pcf
                             overwrite by the SM should hold instead.
                            -Have this IN background reception handling transition use an ITE to check if 'closed_window' = TRUE or FALSE. 
                                -(Could instead use a general bool variable 'acceptance_window_open')
                                -
                
                
 -After my discussion with TTTech, I realize I need SMs to be able to handle PCFs from multiple CMs.
    -The CS and CA sync operation is local within an SM's Lane, but SMs receive IN frames from ALL CMs in the network.
  
  
    \* Variable Updates
    /\ SM_state' = 
    /\ TX_PCF' = 
    /\ local_integration_cycle' = 
    /\ local_sync_membership' = 
    /\ local_async_membership' = 
    \* Variables Unchanged
    /\ UNCHANGED <<vars_from_other_devices, sm_flood_specific_vars, stable_cycle_counter>> 
  
 
========================================================================================================================================================
*)
 
 








=============================================================================
\* Modification History
\* Last modified Fri Jun 05 09:59:51 CDT 2026 by chase
\* Created Fri May 29 08:23:16 MDT 2026 by chase
