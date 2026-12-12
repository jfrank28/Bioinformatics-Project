#!/bin/bash
#SBATCH --job-name=YRSquast
#SBATCH --nodelist=bioinfo3
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=username@ucsb.edu
#SBATCH --nodes=1                   # One node per task
#SBATCH --ntasks=1                  # One task per job
#SBATCH --cpus-per-task=6          # Threads
#SBATCH --mem=120G
#SBATCH --time=72:00:00             # Extra time 
#SBATCH -e YRSquast.err
#SBATCH -o YRSquast.out

# 1 - Load any necessary conda environments

source ~/miniconda3/bin/activate quast

# 2 - Configure Paths [CHANGE THESE!!!]

OUTPUT_DIR=/home/bioinfo3/scratch/02_ASSEMBLY/YRS_QUAST_OUTPUT
MEGAHIT_DEFAULT=/home/bioinfo3/scratch/02_ASSEMBLY/YRS_megahit_output/YRS.final.contigs.fa

# 3 - Pipeline

metaquast.py -o $OUTPUT_DIR \
-l "Megahit_Assembly" \
-t 4 \
-m 1000 \
$MEGAHIT_DEFAULT \
--no-plots

