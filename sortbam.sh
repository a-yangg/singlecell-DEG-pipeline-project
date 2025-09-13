#!/bin/bash

DIR="aligned"
samtools="/usr/bin/samtools"

for FILE in "$DIR"/*.bam; do
	PREFIX=$(echo "$FILE" | sed 's/\.bam$//')
	# sort bam files by position (genomic coordinate)
	"$samtools" sort "$FILE" -o "$PREFIX.sort.bam"
	# generate .bai index file
	"$samtools" index "$PREFIX.sort.bam"
done
