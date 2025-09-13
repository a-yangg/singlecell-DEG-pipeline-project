# Overview

The purpose of this pipeline is to trim, filter, and align raw scRNA-seq data into various
computational file formats that can be utilized as input into an RNA velocity analysis program.

My pipeline incorporated features to trim adapters from each sequence and exclude reads
shorter than 20 base pairs, ensuring only those suitable for downstream analysis are retained.
Additionally, I include features to align the sequences to a mouse reference genome, convert the
resulting SAM file into BAM format, sort the BAM files positionally, merge paired-end
sequences, convert the BAM files into Loom matrix format, then run RNA velocity analysis
using the scVelo package in Python.

## Design

Each processing step is contained within its own script.
By separating the stages in this way, easier troubleshooting should allow a user to run
into fewer errors with one stage in the pipeline. Furthermore, several of the files I used as input were
intrinsic to the specific scRNA-seq experiment, such as the filtered barcodes, genome annotation,
and mouse lung reference genome. If a user were to input custom scRNA-seq samples, they
would need to customize these file locations in order to run the pipeline.

Every script creates a new designated directory to store the output of the
command. For example, the `trim.sh` script accepted the raw sequencing reads from the `raw/`
directory and outputted the trimmed FASTQ files into the “trimmed/” directory. This approach of
creating a new directory for outputs was the case for the `fastqc.sh`, `align.sh` , `merge.sh` , and the
`velocyto.sh` scripts. However, I decided to direct the output for conversion scripts (SAM to BAM,
unsorted BAM to sorted BAM, and BAM indexes) to the same directory: `aligned/` . Due to the
relatively straightforward nature of the file conversion steps and the minimal data processing
involved, I prioritized the ease of accessing both .sam and .bam files from the same subdirectory.

All of the scripts excluding the last (`4220_scVelo_analysis.ipnyb`) were written in Bash. I wanted to 
ensure that the output of each script was able to be easily piped into the next step. In addition, the 
directory location of each script’s input is dependent on the previous script being already run. For 
instance, the `samtobam.sh` script retrieves SAM files from the `aligned/` directory, which is created 
and populated by the preceding `align.sh` script.

The scripts in order of pipeline steps are as follows:
- `parse_settings.sh`
- `pipeline.sh`
- `trim.sh`
- `fastqc.sh` 
- `align.sh`
- `samtobam.sh`
- `sortbam.sh` 
- `merge_sort.sh`
- `velocyto.sh`
- `4220_scVelo_analysis.ipnyb`
