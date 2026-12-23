#!/bin/bash

#SBATCH --partition=t1standard
#SBATCH --account=dyndown
#SBATCH --nodes=3
#SBATCH --ntasks=3
#SBATCH --cpus-per-task=4       # adjust if your nodes have more CPUs
#SBATCH --mail-user=phutton5@alaska.edu
#SBATCH --mail-type=FAIL
#SBATCH --time=10:00:00
#SBATCH --job-name=md5sum_check

DIRS="/beegfs/datasets/DYNDOWN/MIROC6ssp370/post_proc-s1983/{12km,4km,1_33km}"

OUTPUT="/center1/DYNDOWN/phutton5/CMIP6/transfer_checks/hashes1983.md5"

TOTAL_JOBS=$(( SLURM_NTASKS * SLURM_CPUS_PER_TASK ))

srun --ntasks=$SLURM_NTASKS --cpus-per-task=$SLURM_CPUS_PER_TASK \
    bash -c "find $DIRS -type f -size +0 | parallel -j $TOTAL_JOBS md5sum {}" \
    > "$OUTPUT"

echo "MD5 checksum completed. Results saved to $OUTPUT"

