#find /beegfs/datasets/DYNDOWN/MIROC6ssp370/ -type f -exec md5sum {} + > /center1/DYNDOWN/phutton5/CMIP6/transfer_checks/hashes.md5


shopt -s nullglob

output="/center1/DYNDOWN/phutton5/CMIP6/transfer_checks/hashes.md5"

# clear previous file
> "$output"

for year_dir in /beegfs/datasets/DYNDOWN/MIROC6ssp370/post_proc-s*/; do
    YEAR=${year_dir##*-s}
    YEAR=${YEAR%/}

    echo "Processing YEAR=$YEAR"

    for file in "${year_dir}"{12km,4km,1_33km}/*; do
        if [[ -f "$file" && -s "$file" ]]; then
            md5sum "$file" >> "$output"
        else
            echo "$file is missing or zero size" >> "$output"
        fi
    done
done
