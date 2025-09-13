#!/bin/bash

HISAT2="/home/amandayang/miniconda3/bin/hisat2"
REFERENCE="reference/lung.gfp.fa"
INDEX=$(echo "$REFERENCE" | sed 's/.fa$//')
TRIM_DIR="trimmed"
OUT_DIR="aligned"

mkdir -p "$OUT_DIR"

# generate .ht2 index files from reference genome
"$HISAT2"-build "$REFERENCE" "$INDEX"

# align every trimmed FASTQ file with reference genome
	# remove _R1_val_1.fq suffix to get unique prefix, xargs
for TRIM_1 in "$TRIM_DIR"/*_R1_val_1.fq; do

	PREFIX=$(basename "$TRIM_1" _R1_val_1.fq)
	TRIM_2="${TRIM_1/_R1_val_1.fq/_R2_val_2.fq}"

	"$HISAT2" --sensitive -x "$INDEX" -1 "$TRIM_1" -2 "$TRIM_2" -S "$OUT_DIR/${PREFIX}.sam"
done

# align every trimmed FASTQ file with reference genome
# CHANGE THIS & ADD COMMANDS FOR EACH FILE AFTER CHECKING 1ST ONE WORKS:
# ~/software/hisat2-2.2.1/hisat2 --sensitive -x ../reference/lung.gfp 
# /data/sabine/projects/38_fgf8.dave/data/trim/c2div01_R1_val_1.fq 
# -S /data/sabine/projects/38_fgf8.dave/rnaseq.analysis.1/align/c2div01.gfp.R1.sam
