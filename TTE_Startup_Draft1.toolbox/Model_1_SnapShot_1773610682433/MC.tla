---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_177361067987126000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_177361067987127000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_177361067987128000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_177361067987129000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_177361067987130000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_177361067987131000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_177361067987132000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_177361067987133000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_177361067987134000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_177361067987135000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_177361067987136000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_177361067987137000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_177361067987138000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_177361067987139000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_177361067987140000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_177361067987141000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_177361067987142000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_177361067987143000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_177361067987144000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_177361067987145000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_177361067987146000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_177361067987147000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_177361067987148000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_177361067987149000 == 
8
----

=============================================================================
\* Modification History
\* Created Sun Mar 15 15:37:59 MDT 2026 by chase
