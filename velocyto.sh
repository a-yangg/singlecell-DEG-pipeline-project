#!/bin/bash

# mouse genome annotation (.gtf file)
GTF=mm10.rmsk.gtf
URL=https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_mouse/release_M1/gencode.vM1.annotation.gtf.gz

if [ ! -f "$GTF" ]; then
	wget -O "${GTF}.gz" "$URL"
	gunzip "${GTF}.gz"
else
	echo "$GTF already exists, skip download"
fi


BAM_DIR="merged"
OUT_DIR="looms"

mkdir -p "$OUT_DIR"

# stored in current directory:
# genes.gtf file = genome annotation file
# mm10.rmsk.gtf = repeat masker file
# filtered barcodes = unique to each scRNA-seq run

for FILE in "$BAM_DIR"/*.bam; do
	PREFIX=$(basename "$FILE" .bam)
	BARCODE_FILE="./$PREFIX.filtered_barcodes.tsv"
	velocyto run -b "$BARCODE_FILE" -o "$OUT_DIR" -m mm10.rmsk.gtf "$FILE" genes.gtf
done
