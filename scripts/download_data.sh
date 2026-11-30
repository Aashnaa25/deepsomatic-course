#!/bin/bash
DATA_HTTP_DIR="https://storage.googleapis.com/deepvariant/deepsomatic-case-studies/quick-start"
wget "${DATA_HTTP_DIR}"/S1395_WGS_ilm_tumor.bwa.dedup.chr1.quickstart.bam
wget "${DATA_HTTP_DIR}"/S1395_WGS_ilm_tumor.bwa.dedup.chr1.quickstart.bam.bai
wget "${DATA_HTTP_DIR}"/S1395_WGS_ilm_normal.bwa.dedup.chr1.quickstart.bam
wget "${DATA_HTTP_DIR}"/S1395_WGS_ilm_normal.bwa.dedup.chr1.quickstart.bam.bai
wget "${DATA_HTTP_DIR}"/GRCh38_no_alts_chr1.fasta
wget "${DATA_HTTP_DIR}"/GRCh38_no_alts_chr1.fasta.fai
wget "${DATA_HTTP_DIR}"/SEQC2_truth.chr1.quick_start.vcf.gz
wget "${DATA_HTTP_DIR}"/SEQC2_truth.chr1.quick_start.vcf.gz.tbi
wget "${DATA_HTTP_DIR}"/SEQC2_truth.chr1.quick_start.bed
