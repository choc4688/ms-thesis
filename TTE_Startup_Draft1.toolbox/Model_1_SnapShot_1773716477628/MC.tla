---- MODULE MC ----
EXTENDS TTE_Startup_Draft1, TLC

\* CONSTANT definitions @modelParameterConstants:0sm_stable_to_unsync_threshold_async
const_177371647449850000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:1sm_dispatch_int
const_177371647449851000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:2sm_unsync_to_sync_threshold
const_177371647449852000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:3sm_tentative_to_sync_threshold
const_177371647449853000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:4sm_cs_offset_timeout
const_177371647449854000 == 
0
----

\* CONSTANT definitions @modelParameterConstants:5num_unstable_cycles
const_177371647449855000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:6sm_sync_to_sync_threshold
const_177371647449856000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:7num_stable_cycles
const_177371647449857000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:8sm_receive_int
const_177371647449858000 == 
1
----

\* CONSTANT definitions @modelParameterConstants:9sm_integrate_to_sync_threshold
const_177371647449859000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:10sm_stable_to_sync_threshold
const_177371647449860000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:11sm_sync_to_unsync_threshold_async
const_177371647449861000 == 
2
----

\* CONSTANT definitions @modelParameterConstants:12sm_ca_offset_timeout
const_177371647449862000 == 
3
----

\* CONSTANT definitions @modelParameterConstants:13integration_cycle_duration
const_177371647449863000 == 
5
----

\* CONSTANT definitions @modelParameterConstants:14start_SM_TENTATIVE_SYNC
const_177371647449864000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:15start_SM_UNSYNC
const_177371647449865000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:16start_SM_INTEGRATE
const_177371647449866000 == 
TRUE
----

\* CONSTANT definitions @modelParameterConstants:17start_SM_STABLE
const_177371647449867000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:18start_SM_SYNC
const_177371647449868000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:19max_SM
const_177371647449869000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:20max_channels
const_177371647449870000 == 
6
----

\* CONSTANT definitions @modelParameterConstants:21start_SM_WAIT_4_CYCLE_START_CS
const_177371647449871000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:22start_SM_FLOOD
const_177371647449872000 == 
FALSE
----

\* CONSTANT definitions @modelParameterConstants:26max_integration_cycle
const_177371647449873000 == 
8
----

=============================================================================
\* Modification History
\* Created Mon Mar 16 21:01:14 MDT 2026 by chase
