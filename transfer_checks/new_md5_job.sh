#!/bin/bash
#SBATCH --partition=t1standard
#SBATCH --account=dyndown
#SBATCH --nodes=3
#SBATCH --ntasks=3
#SBATCH --cpus-per-task=4
#SBATCH --mail-user=phutton5@alaska.edu
#SBATCH --mail-type=FAIL
#SBATCH --time=10:00:00
#SBATCH --job-name=md5sum_check

BASE="/beegfs/datasets/DYNDOWN/MIROC6ssp370/post_proc-s1983"
OUTPUT="/center1/DYNDOWN/phutton5/CMIP6/transfer_checks/hashes1983.md5"

TOTAL_JOBS=$SLURM_CPUS_PER_TASK

echo "Using $TOTAL_JOBS parallel jobs"

find $BASE/{12km,4km,1_33km} -type f -size +0 -print0 | \
    xargs -0 -n 1 -P $TOTAL_JOBS md5sum > "$OUTPUT"

echo "MD5 checksum completed. Results saved to $OUTPUT"
