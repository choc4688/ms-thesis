----------------------- MODULE Utility -----------------------

(*
========================================================================================================================================================
 Utility Module Description
 --------------------------
 
 This module contains definitions of components shared across multiple modules (SM, CM, S3_Minimal_Lane).
 
 Components:
    1. Coldstart PCF (CS)
    2. Coldstart Acknowledgement PCF (CA)
    3. Integration PCF (IN)
  
========================================================================================================================================================
*)










(*
========================================================================================================================================================
 PCF Model Assumptions and Limitations
 -------------------------------------
 
 1. The "pcf_membership_new" field of PCFs can be modeled as an integer rather than array in the model for S3 because S3 assumes SMs are Standard
    Integrity. 
        -In Standard Integrity, there are no checks of specific entries within the membership vector for any transition.
        -Motivation: Vectors add more strain to SMT solvers than integers. Keeping the model simple improves performance.
 2. ***** 
 3. The field "pcf_transparent_clock" is not needed for any state transitions or properties in this model, so it can be omitted for simplicity.
  
========================================================================================================================================================
*)


\* -----Enumeration of PCF Types (set to Apalache Type 'Str' at the topology-level)------
CONSTANTS NULL, CS, CA, INTE
\* --------------------------------------------------------------------------------------

null_pcf ==
[
   pcf_type |-> NULL,
   pcf_integration_cycle |-> 0,
   pcf_membership_new |-> 0,
   pcf_sync_priority |-> param_sync_priority,
   pcf_sync_domain |-> param_sync_domain
]

coldstart_pcf_uncompressed(param_sync_domain, param_sync_priority) ==
[
   pcf_type |-> CS,
   pcf_integration_cycle |-> 0,
   pcf_membership_new |-> ***,
   pcf_sync_priority |-> param_sync_priority,
   pcf_sync_domain |-> param_sync_domain
]

coldstart_ack_pcf_uncompressed(param_sync_domain, param_sync_priority) ==
[
   pcf_type |-> CA,
   pcf_integration_cycle |-> 0,
   pcf_membership_new |-> ***,
   pcf_sync_priority |-> param_sync_priority,
   pcf_sync_domain |-> param_sync_domain
]

integration_pcf_uncompressed(param_sync_domain, param_sync_priority, param_integration_cycle) ==
[
   pcf_type |-> INTE,
   pcf_integration_cycle |-> param_integration_cycle,
   pcf_membership_new |-> 1,
   pcf_sync_priority |-> param_sync_priority,
   pcf_sync_domain |-> param_sync_domain
]


(*
========================================================================================================================================================
 Dev Notes (Construction Zone)
 -------------------------------------
 
 -Need to make sure I'm handling "masquerading" faulty node membership (see 2nd NOTE on page 42 of AS6802)
 
 -Do CS and CA PCFs sent by the SM have an empty membership, or 1 bit set?
    -It's generally supposed to indicate sync status, so you would think empty b/c the device isn't sync'd yet.
    -BUT: Section 9.5.2 says the CM checks the # of bits set in pcf_membership_new.
    -The real issue is that it's not specified in the spec.
    
 -I may need the vector in the compression function. If it receives 2 PCFs that have membership of 2, how does it know there isn't overlap?
    -Does this ever happen in the standard integrity case?
  
 
========================================================================================================================================================
*)




=============================================================================
\* Modification History
\* Last modified Wed Jun 03 13:34:46 CDT 2026 by chase
\* Created Fri May 29 08:23:16 MDT 2026 by chase
