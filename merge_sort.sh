#!/bin/bash

samtools="/usr/bin/samtools"
DIR="aligned"
OUT_DIR="merged"

mkdir -p "$OUT_DIR"

merge_sort() {
	bam1="$1"
	bam2="$2"
	prefix="$3"
	# merge corresponding bam files
	"$samtools" merge -f "$OUT_DIR/$prefix.merged.bam" "$DIR/$bam1" "$DIR/$bam2"
	# sort by position
	"$samtools" sort "$OUT_DIR/$prefix.merged.bam" -o "$OUT_DIR/$prefix.bam"
	"samtools" index "$OUT_DIR/$prefix.bam"
	# remove unsorted merged bam
	rm "$OUT_DIR/$prefix.merged.bam"

}

merge_sort "c2div01.bam" "c2div41.bam" "C1"
merge_sort "c2div02.bam" "c2div42.bam" "C2"
merge_sort "c2div03.bam" "c2div43.bam" "C3"
