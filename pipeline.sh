#!/bin/bash

# inputs
SETTINGS_FILE=$1
# if no job_dir provided, default to tmp
JOB_DIR=${2:-tmp}

mkdir -p "$JOB_DIR"

run() {
	script=$1
	step_name=$(basename "$script")
	# get settings
	settings=$(grep "^$script," "$SETTINGS_FILE" | cut -d',' -f2)
	if [[ -n $settings ]]; then
		"./$script_name" "$settings" "$JOB_DIR"
	fi
}

# pipeline steps
run trim.sh
run fastqc.sh
run align.sh
run samtobam.sh
run sortbam.sh
run merge_sort.sh
run velocyto.sh

# run jupyter notebook
if [[ -f "4220_scVelo_analysis.ipynb" ]]; then
	jupyter nbconvert --to notebook --execute --output-dir="$JOB_DIR" "4220_scVelo_analysis.ipynb"
fi

echo "results stored in $JOB_DIR."
