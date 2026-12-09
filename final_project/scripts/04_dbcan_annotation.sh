#!/bin/bash
#SBATCH --job-name=dbcan
#SBATCH --account=hammert_lab
#SBATCH --partition=standard
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=01:30:00
#SBATCH --array=1-10
#SBATCH --output=logs/%x_%A_%a.out
#SBATCH --error=logs/%x_%A_%a.err

#RUNNING DBCAN ANNOTATION WITH ARRAY SLURM

set -euo pipefail

base=/share/fscratch/class-ecoevo282/sgalleg4/ee282/final_project
fasta_dir=$base/iso_filt
db=$base/dbcan_db
codes=$fasta_dir/codes.txt

code=$(sed -n "${SLURM_ARRAY_TASK_ID}p" "$codes")
echo "Task $SLURM_ARRAY_TASK_ID: $code"

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /pub/sgalleg4/conda_envs/dbcan

time run_dbcan CAZyme_annotation \
  --input_raw_data "$fasta_dir/${code}_tagged.faa" \
  --mode protein \
  --db_dir "$db" \
  --output_dir "$base/dbcan_out/$code" \
  --threads "$SLURM_CPUS_PER_TASK"
