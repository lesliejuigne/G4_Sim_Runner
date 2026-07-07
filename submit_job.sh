#!/bin/bash
#
#SBATCH --array=0-499
#SBATCH --time=2-23:30:00
#SBATCH --partition long
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=3GB
#SBATCH --mail-user=leslie.juigne@physik.uzh.ch
#SBATCH --mail-type=BEGIN,FAIL
#SBATCH --output=/disk/data1/lze/ljuign/run7_g4sim_v11/out/slurmjobs/temp.out

# --- Arguments ---
MACRO_PATH=$1
OUT_PREFIX=$2
BIAS=$3

LOG_DIR="/disk/data1/lze/ljuign/run7_g4sim_v11/out"
mkdir -p "$LOG_DIR"

LOG_FILE="${LOG_DIR}/Output-${OUT_PREFIX}.out"
echo "Logging to $LOG_FILE"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "Running macro $MACRO_PATH with output prefix $OUT_PREFIX and bias=$BIAS"

# Record start time
if [ "$SLURM_ARRAY_TASK_ID" -eq 0 ]; then
    echo $(date +%s) > job_${SLURM_ARRAY_JOB_ID}.start
fi

# Run wrapper script
srun ./run_in_container.sh \
    $SLURM_ARRAY_TASK_ID $SLURM_ARRAY_JOB_ID $SLURM_ARRAY_TASK_MAX \
    $SLURM_JOB_NAME $SLURM_JOB_PARTITION \
    "$MACRO_PATH" "$OUT_PREFIX" "$BIAS"

# Summary mail
if [ "$SLURM_ARRAY_TASK_ID" -eq "$SLURM_ARRAY_TASK_MAX" ]; then
    start_time=$(cat job_${SLURM_ARRAY_JOB_ID}.start)
    end_time=$(date +%s)
    runtime=$((end_time - start_time))
    runtime_hms=$(printf '%02d:%02d:%02d\n' $((runtime/3600)) $((runtime%3600/60)) $((runtime%60)))

    echo -e "Simulation: $SLURM_JOB_NAME\nJob ID: $SLURM_ARRAY_JOB_ID\nTasks: $((SLURM_ARRAY_TASK_MAX+1))\nRuntime: $runtime_hms" \
        | mail -s "SLURM job array $SLURM_JOB_NAME finished" leslie.juigne@physik.uzh.ch

    rm -f job_${SLURM_ARRAY_JOB_ID}.start
fi