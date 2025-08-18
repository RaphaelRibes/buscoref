#!/bin/bash

#SBATCH --job-name=busco_medicago      # Job name
#SBATCH --output=busco_medicago_%j.out # Standard output and error log
#SBATCH --error=busco_medicago_%j.err  # Separate error log
#SBATCH --partition=agap_long               # Partition to submit to (check your cluster's partitions)
#SBATCH --ntasks=1                     # Run a single task
#SBATCH --cpus-per-task=16             # Number of CPU cores per task
#SBATCH --mem=32G                      # Job memory request

# --- Script Configuration ---

# Input genome file path
GENOME_FILE="/storage/replicated/cirad/projects/GE2POP/REFERENCES/MEDICAGO/truncat/genomeA17v5/MtrunA17r5.0-20161119-ANR.genome.fasta"

# BUSCO lineage to use
LINEAGE="fabales_odb10"

# Name for the output directory
OUTPUT_NAME="busco_medicago_truncatula_A17v5"

# Number of threads to use (should match --cpus-per-task)
CPU_THREADS=16

# --- End of Configuration ---


# --- Job Execution ---

# Load the pixi module or ensure it's in your PATH
# This command might differ on your specific HPC environment.
# You might need to use 'module load pixi' or source your .bashrc
# if pixi is installed locally.
echo "Checking for pixi..."
if ! command -v pixi &> /dev/null
then
    echo "pixi could not be found. Please ensure it is installed and in your PATH."
    exit 1
fi
echo "Pixi found."

echo "----------------------------------------"
echo "Starting BUSCO analysis..."
echo "Date: $(date)"
echo "Genome: ${GENOME_FILE}"
echo "Lineage: ${LINEAGE}"
echo "Output: ${OUTPUT_NAME}"
echo "CPUs: ${CPU_THREADS}"
echo "----------------------------------------"

# Run the BUSCO analysis using the 'busco' task defined in pixi.toml
# The arguments are passed to the busco command.
pixi run busco \
  --in "${GENOME_FILE}" \
  --out "${OUTPUT_NAME}" \
  --lineage_dataset "${LINEAGE}" \
  --mode genome \
  --cpu "${CPU_THREADS}" \
  --force

echo "----------------------------------------"
echo "BUSCO analysis finished."
echo "Date: $(date)"
echo "----------------------------------------"

