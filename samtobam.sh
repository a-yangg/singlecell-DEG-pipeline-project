#!/bin/bash

SAM_DIR="aligned"
samtools="/usr/bin/samtools"

for FILE in "$SAM_DIR"/*.sam; do
	PREFIX=$(echo "$FILE" | sed 's/\.sam$//')
	"$samtools" view -bS "$FILE" -o "$PREFIX.bam"
done
