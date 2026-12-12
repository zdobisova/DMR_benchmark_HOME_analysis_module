
#!/bin/bash

# Input directory
inhome="$1"

# Check argument
if [ -z "$inhome" ]; then
    echo "Usage: bash create_lab.sh <input_directory>"
    exit 1
fi

# Convert to absolute path
inhome="$(realpath "$inhome")"

# Find treatment and control TSV files, newest first
treatment_files=("$inhome"/*treatment*tsv)
control_files=("$inhome"/*control*tsv)

# Check files exist
if [ ! -f "${treatment_files[0]}" ]; then
    echo "ERROR: No treatment TSV files found."
    exit 1
fi

if [ ! -f "${control_files[0]}" ]; then
    echo "ERROR: No control TSV files found."
    exit 1
fi

# Sort files by modification time (newest first)
treatment_files=($(ls -t "${treatment_files[@]}"))
control_files=($(ls -t "${control_files[@]}"))

# Generate output file in the input directory
{
    printf "treatment"
    printf "\t%s" "${treatment_files[@]}"
    printf "\n"

    printf "control"
    printf "\t%s" "${control_files[@]}"
    printf "\n"
} > "$inhome/treatment_control.lab"

echo "Successfully created: $inhome/treatment_control.lab"