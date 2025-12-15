#!/bin/bash
#SBATCH --account=rrg-pnroy
#SBATCH --job-name=N10_M10_V01
#SBATCH --mem=4G
#SBATCH --time=02:00:00

module load julia/1.11.3

julia main.jl

