
#!/bin/bash

# Input arguments
inhome="$1"
group1="$2"
group2="$3"

# Check arguments
if [ -z "$inhome" ] || [ -z "$group1" ] || [ -z "$group2" ]; then
    echo "Usage: bash create_lab.sh <input_directory> <group1> <group2>"
    exit 1
fi

# Convert to absolute path
inhome="$(realpath "$inhome")"

# Find TSV files for each group
group1_files=("$inhome"/*"$group1"*tsv)
group2_files=("$inhome"/*"$group2"*tsv)

# Check files exist
if [ ! -f "${group1_files[0]}" ]; then
    echo "ERROR: No $group1 TSV files found."
    exit 1
fi

if [ ! -f "${group2_files[0]}" ]; then
    echo "ERROR: No $group2 TSV files found."
    exit 1
fi

# Sort files by modification time (newest first)
mapfile -t group1_files < <(printf '%s\n' "${group1_files[@]}" | xargs -d '\n' ls -t)
mapfile -t group2_files < <(printf '%s\n' "${group2_files[@]}" | xargs -d '\n' ls -t)

# Generate output file
{
    printf "%s" "$group1"
    printf "\t%s" "${group1_files[@]}"
    printf "\n"

    printf "%s" "$group2"
    printf "\t%s" "${group2_files[@]}"
    printf "\n"

} > "$inhome/${group1}_${group2}.lab"

echo "Successfully created: $inhome/${group1}_${group2}.lab"