#!/bin/bash
shopt -s nullglob  # avoid errors if glob matches nothing

for year_dir in /beegfs/datasets/DYNDOWN/MIROC6ssp370/post_proc-s*/; do
    YEAR=${year_dir##*-s}  # extract year after -s
    echo "Checking files for YEAR=$YEAR"

    # loop over the 3 resolutions
    for file in "$year_dir"{12km,4km,1_33km}/*; do
        if [ ! -f "$file" ] || [ ! -s "$file" ]; then
            echo "$file is missing or zero size"
            continue  # skip checksum if file is bad
        fi

        # compute md5sum
        md5_output=$(md5sum "$file" 2>/dev/null)
        if [ $? -ne 0 ]; then
            echo "Failed to compute md5sum for $file"
        fi
    done
done
