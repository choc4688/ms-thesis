# ms-thesis
CU Boulder ECE Master's Thesis Model Repository

## Current State

- Fully implemented model based on [Model-Based Analysis of Timed-Triggered Ethernet](https://ieeexplore.ieee.org/document/6382445) 2012 Paper + related SAL model, excluding fault tolerance for now.

- Model used is "Model-1-Snapshot", not "Model-1"
    - Contains properties to verify, assignment of top-level constants, solver settings, and identification of specific Init and Next predicates.

- Able to run without errors. SMs and CMs are able to send messages to each other and update their internal states accordingly.

- As of now, runs are not yet verifying any specific properties.

## Branches

- 1 SM + 1 CM Case (1sm-1cm)
    - Used for local tests and development. The state space is small enough that it can complete a run quickly.

- 6 SM + 6 SM Case (main)
    - Setup to verify the same proof with the exact same configuration as the 2012 SAL Paper.
    - Still needs proof setup.
    - Currently unverified due to limited computing power.

- Calendar Automata (calendar-automata)
    - To be added soon.
    - For changes specific to the calendar automata implementation and changes.

- S3 (s3)
    - To be added soon.
    - For S3 verification, the main goal of the thesis.

## In-Progress + Near Future Development

- Fault Tolerance Implementation + Fault Cases
- Apalache symbolic model checker setup for TLA+
- Analysis of Apalache vs TLC performance
- Implementation of Calendar Automata for TTE Sync. Variation of basic setup used in 1sm-1cm and 6sm-6cm case.
- Double checking each state transition in the TLA+ model correctly matches the SAE AS6802 Standard.
- Additional model changes (parameterization, adding CM STABLE state transitions, further logical checks on model, reorganization of constants, etc.)


