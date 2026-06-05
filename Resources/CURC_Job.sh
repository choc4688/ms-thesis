#!/bin/bash

#SBATCH --nodes=1
#SBATCH --time=00:05:00
#SBATCH --partition=atesting
#SBATCH --qos=testing
#SBATCH --ntasks=1
#SBATCH --job-name=choc4688-tlc-run
#SBATCH --output=choc4688-tlc-run.%j.out

java -cp tla2tools.jar tlc2.TLC -config ApalacheRun.cfg  ms-thesis-main/TTE_Startup_Draft1.tla
