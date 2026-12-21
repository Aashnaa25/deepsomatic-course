#!/bin/bash
# Usage: vcf_summary.sh <file.vcf.gz>
# Prints a count of FILTER verdicts in a VCF.
echo "Verdict counts for $1:"
gzip -dc "$1" | grep -v '^#' | cut -f7 | sort | uniq -c | sort -rn
