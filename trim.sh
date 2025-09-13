#!/bin/bash

# set parameters for cutadapt
THREADS=4
LENGTH=20
ERROR_RATE=0.1
QUALITY=20
MIN_OVERLAP=1
ADAPTER_SEQ="AGATCGGAAGAGC"
DATA_DIR="raw"
TRIM_DIR="trimmed"

mkdir -p "$TRIM_DIR"

# process each sample
for R1 in "$DATA_DIR"/*_R1.fastq; do

	PREFIX=$(basename "$R1" "_R1.fastq")
	R2="${DATA_DIR}/${PREFIX}_R2.fastq"

	cutadapt -j "$THREADS" -m "$LENGTH" -e "$ERROR_RATE" -q "$QUALITY" -O "$MIN_OVERLAP" -a "$ADAPTER_SEQ" \
	-o "$TRIM_DIR/${PREFIX}_R1_val_1.fq" -p "$TRIM_DIR/${PREFIX}_R2_val_2.fq" \
	"$R1" "$R2" > "$TRIM_DIR/${PREFIX}_trim_report.txt"
done

