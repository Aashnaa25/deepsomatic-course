#!/bin/bash
cd ~/deepsomatic-course
mkdir -p output

time docker run --platform linux/amd64 \
  -v ~/deepsomatic-course:/data \
  google/deepsomatic:1.10.0 \
  run_deepsomatic \
  --model_type=WGS \
  --ref=/data/GRCh38_no_alts_chr1.fasta \
  --reads_normal=/data/S1395_WGS_ilm_normal.bwa.dedup.chr1.quickstart.bam \
  --reads_tumor=/data/S1395_WGS_ilm_tumor.bwa.dedup.chr1.quickstart.bam \
  --output_vcf=/data/output/HCC1395_deepsomatic_quickstart.vcf.gz \
  --sample_name_tumor=tumor \
  --sample_name_normal=normal \
  --num_shards=1 \
  --logging_dir=/data/output/logs \
  --vcf_stats_report=true \
  --regions=chr1:10,000,000-10,100,000
