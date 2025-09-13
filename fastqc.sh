#!/bin/bash

TRIM_DIR="trimmed"
FASTQC_DIR="fastqc_reports"

mkdir -p "$FASTQC_DIR"

for FILE in "$TRIM_DIR"/*.fq; do
	fastqc "$FILE" -o "$FASTQC_DIR"
done
