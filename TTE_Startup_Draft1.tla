------------------------- MODULE TTE_Startup_Draft1 -------------------------

EXTENDS Integers, SM, CM


\* Try one instance SM and one instance CM
\* Assign the message out of one to the message in of the other and vice versa

\*VARIABLES sm_to_cm_links, cm_to_sm_links

\*VARIABLES SM_messages_out, CM_messages_out, SM_messages_in, CM_messages_in


\* cm_to_sm_links[1], the [1] indicates it's SM ID 1



TYPE_SM_messages_out == [TYPE_SM_ids -> [TYPE_CM_ids -> TYPE_message]]
TYPE_CM_messages_out == [TYPE_CM_ids -> [TYPE_SM_ids -> [TYPE_transparent_messages -> TYPE_message]]]



\*Top_Next == 
\*        /\ CM_messages_in' =
\*                [j \in TYPE_CM_ids |-> [i \in TYPE_SM_ids |-> 
\*                    IF SM_messages_out[i][j] = empty_message 
\*                    THEN empty_message
\*                    ELSE SM_messages_out[i][j]
\*                ]]
\*        /\ SM_messages_in' = 
\*                [i \in TYPE_SM_ids |-> [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |->
\*                    IF CM_messages_out[j][i][z]/=empty_message
\*                    THEN CM_messages_out[j][i][z]
\*                    ELSE empty_message
\*                ]]]
\*                
\*        /\ UNCHANGED <<SM_messages_out, CM_messages_out>>
\*        
\*        
        
        
   
    
Test_Setup == cm_poweron_timeout = TRUE      
       
\* Initialize all messages to empty_message
\*Top_Init ==
\*        /\ Test_Setup
\*        
\*        /\ SM_Init
\*        /\ CM_Init
\*
\*        /\ CM_messages_in = [j \in TYPE_CM_ids |-> [i \in TYPE_SM_ids |-> empty_message]]
\*        /\ SM_messages_in = [i \in TYPE_SM_ids |-> [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]]
\*
\*        /\ CM_messages_out = [cm \in TYPE_CM_ids |-> [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]]
\*        /\ SM_messages_out = [sm \in TYPE_SM_ids |-> [ch \in TYPE_CM_ids |-> empty_message]]
\*  
\*          
\*SM_1 == INSTANCE SM WITH sm_master_id <- 1, sm_message_in <- SM_messages_in[1], sm_message_out <- SM_messages_out[1]
\*CM_2 == INSTANCE CM WITH cm_master_id <- 2, cm_message_in <- CM_messages_in[2], cm_message_out <- CM_messages_out[2]
\*         
    
    
VARIABLES SM_1_messages_out, CM_2_messages_out, SM_1_messages_in, CM_2_messages_in        


SM_1 == INSTANCE SM WITH sm_master_id <- 1, sm_message_in <- SM_1_messages_in, sm_message_out <- SM_1_messages_out
CM_2 == INSTANCE CM WITH cm_master_id <- 2, cm_message_in <- CM_2_messages_in, cm_message_out <- CM_2_messages_out
        
        
        
\*Top_Init ==
\*        /\ Test_Setup
\*
\*        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
\*        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]
\*
\*        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\*        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
\*        
\*        /\ SM_Init
\*        /\ CM_Init
  
  
Top_Init ==
        /\ Test_Setup

        /\ CM_2_messages_in = [i \in TYPE_SM_ids |-> empty_message]
        /\ SM_1_messages_in = [j \in TYPE_CM_ids |-> [z \in TYPE_transparent_messages |-> empty_message]]

        /\ CM_2_messages_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
        /\ SM_1_messages_out = [ch \in TYPE_CM_ids |-> empty_message]
        
        /\ SM_Init
        /\ CM_Init
          
                
        
Top_Next == 
        /\ CM_2_messages_in' = SM_1_messages_out[2]


        /\ SM_1_messages_in' = 
                [z \in TYPE_transparent_messages |->
                        CM_2_messages_out[1][z]
                ]
                
        /\ UNCHANGED <<SM_1_messages_out, CM_2_messages_out>>
        
              
        
            
            
\*Top_Type_OK == 
\*        /\ SM_messages_out \in TYPE_SM_messages_out
\*        /\ CM_messages_out \in TYPE_CM_messages_out


\*[S -> T]: Set of functions f with f[x] \in T for x \in S
\*TYPE_membership == [TYPE_SM_ids -> BOOLEAN]



\*TypeOK ==   /\ max_SM \in 0..6
\*            /\ max_channels \in 0..6 
\*            /\ SM_current_priority \in TYPE_SM_priority
\*            /\ SM_new_priority \in TYPE_SM_priority
        
        
        
        
\*CM_messages_in = 
\*      [[j:TYPE_CM_ids] [[i:TYPE_SM_ids] 
\*      IF SM_messages_out[i][j]/=empty_message THEN
\*        IF (j=1 OR j=3 OR j=5) AND
\*          ((before_clique_connectivity_SM_out[i][j] AND before_clique_connectivity_CM_in_from_SM[j][i]) OR
\*          (before_clique_connectivity_CM_in_from_CM[j][j+1] AND before_clique_connectivity_CM_out_to_CM[j+1][j] AND                                             
\*           before_clique_connectivity_SM_out[i][j+1] AND before_clique_connectivity_CM_in_from_SM[j+1][i])) 
\*        THEN SM_messages_out[i][j]
\*        ELSIF (j=2 OR j=4 OR j=6) AND
\*          ((before_clique_connectivity_SM_out[i][j] AND before_clique_connectivity_CM_in_from_SM[j][i]) OR
\*          (before_clique_connectivity_CM_in_from_CM[j][j-1] AND before_clique_connectivity_CM_out_to_CM[j-1][j] AND                                             
\*           before_clique_connectivity_SM_out[i][j-1] AND before_clique_connectivity_CM_in_from_SM[j-1][i])) 
\*        THEN SM_messages_out[i][j]
\*        ELSE empty_message  
\*        ENDIF
\*      ELSE empty_message    
\*      ENDIF]];        




\* Part of SM Init:
\* /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
\* message_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM

\* Part of CM Init: 
\* /\ cm_message_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\* message_in: ARRAY TYPE_SM_ids OF TYPE_message, % Incoming messages from SMs


\* ------------------------------------------------------------------------------

\* So link SM to CM
\* /\ sm_message_out = [ch \in TYPE_CM_ids |-> empty_message]
\* message_in: ARRAY TYPE_SM_ids OF TYPE_message, % Incoming messages from SMs


\* Link CM to SM
\* /\ cm_message_out = [id \in TYPE_SM_ids |-> [tm \in TYPE_transparent_messages |-> empty_message]]
\* message_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM





\*
\*INPUT
\*
\*CM_messages_out: ARRAY TYPE_CM_ids OF ARRAY TYPE_SM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Incoming messages from CM
\*SM_messages_out: ARRAY TYPE_SM_ids OF ARRAY TYPE_CM_ids OF TYPE_message % Incoming messages from SM
\*
\*OUTPUT
\*
\*SM_messages_in: ARRAY TYPE_SM_ids OF ARRAY TYPE_CM_ids OF ARRAY TYPE_transparent_messages OF TYPE_message, % Outgoing messages to SM
\*CM_messages_in: ARRAY TYPE_CM_ids OF ARRAY TYPE_SM_ids OF TYPE_message % Outgoing messages to CM










=============================================================================
\* Modification History
\* Last modified Thu Mar 26 00:49:21 MDT 2026 by chase
\* Created Mon Mar 02 19:42:40 MST 2026 by chase



