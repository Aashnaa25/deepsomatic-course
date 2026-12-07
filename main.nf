params.tumor  = "S1395_WGS_ilm_tumor.bwa.dedup.chr1.quickstart.bam"
params.normal = "S1395_WGS_ilm_normal.bwa.dedup.chr1.quickstart.bam"
params.ref    = "GRCh38_no_alts_chr1.fasta"
params.region = "chr1:10,000,000-10,100,000"
params.outdir = "results"

process DEEPSOMATIC {
    container 'google/deepsomatic:1.10.0'
    publishDir params.outdir, mode: 'copy'

    input:
    path tumor
    path tumor_bai
    path normal
    path normal_bai
    path ref
    path ref_fai

    output:
    path "deepsomatic_out/*"

    script:
    """
    mkdir -p deepsomatic_out
    run_deepsomatic \\
      --model_type=WGS \\
      --ref=${ref} \\
      --reads_normal=${normal} \\
      --reads_tumor=${tumor} \\
      --output_vcf=deepsomatic_out/HCC1395_quickstart.vcf.gz \\
      --sample_name_tumor=tumor \\
      --sample_name_normal=normal \\
      --num_shards=1 \\
      --regions=${params.region}
    """
}

workflow {
    DEEPSOMATIC(
        file(params.tumor),
        file(params.tumor + ".bai"),
        file(params.normal),
        file(params.normal + ".bai"),
        file(params.ref),
        file(params.ref + ".fai")
    )
}
