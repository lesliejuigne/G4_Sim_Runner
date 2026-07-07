import subprocess

submit_script = "./submit_job.sh"

try:
    from job_config import simulations, bias_options
    for macro_path, out_prefix in simulations:
        for bias in bias_options:
            # We replace slashes in the job name so SLURM doesn't get confused
            job_name = f"{out_prefix}_b{bias}"
            
            cmd = f"sbatch --job-name='{job_name}' {submit_script} '{macro_path}' '{out_prefix}' '{bias}'"
            print(f"Submitting: {cmd}")
            subprocess.run(cmd, shell=True)
except Exception as e:
    print(f"Error submitting jobs: {e}")