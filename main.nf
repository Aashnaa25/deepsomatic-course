params.tumor  = "S1395_WGS_ilm_tumor.bwa.dedup.chr1.quickstart.bam"
params.normal = "S1395_WGS_ilm_normal.bwa.dedup.chr1.quickstart.bam"
params.ref    = "GRCh38_no_alts_chr1.fasta"
params.region = "chr1:10,000,000-10,100,000"
params.outdir = "results"
process MAKE_EXAMPLES {
    container 'google/deepsomatic:1.10.0'

    input:
    path tumor
    path tumor_bai
    path normal
    path normal_bai
    path ref
    path ref_fai

    output:
    path "make_examples_somatic.tfrecord*", emit: examples
    path "make_examples_somatic_call_variant_outputs.tfrecord*", emit: cvo

    script:
    """
    make_examples_somatic --mode calling \\
      --ref ${ref} --reads_tumor ${tumor} --reads_normal ${normal} \\
      --examples "make_examples_somatic.tfrecord@1.gz" \\
      --checkpoint "/opt/models/deepsomatic/wgs" \\
      --checkpoint_json "/opt/models/deepsomatic/wgs/model.example_info.json" \\
      --call_small_model_examples \\
      --regions "${params.region}" \\
      --sample_name_normal normal \\
      --sample_name_tumor tumor \\
      --task 0
    """
}

process CALL_VARIANTS {
    container 'google/deepsomatic:1.10.0'

    input:
    path examples

    output:
    path "call_variants_output*.gz"

    script:
    """
    call_variants \\
      --outfile "call_variants_output.tfrecord.gz" \\
      --examples "make_examples_somatic.tfrecord@1.gz" \\
      --checkpoint "/opt/models/deepsomatic/wgs"
    """
}

process POSTPROCESS {
    container 'google/deepsomatic:1.10.0'
    publishDir params.outdir, mode: 'copy'

    input:
    path predictions
    path cvo
    path ref
    path ref_fai

    output:
    path "HCC1395_quickstart.vcf.gz*"

    script:
    """
    postprocess_variants \\
      --ref ${ref} \\
      --infile "call_variants_output.tfrecord.gz" \\
      --outfile "HCC1395_quickstart.vcf.gz" \\
      --process_somatic=true \\
      --small_model_cvo_records "make_examples_somatic_call_variant_outputs.tfrecord@1.gz"
    """
}

workflow {
    MAKE_EXAMPLES(
        file(params.tumor),
        file(params.tumor + ".bai"),
        file(params.normal),
        file(params.normal + ".bai"),
        file(params.ref),
        file(params.ref + ".fai")
    )
    CALL_VARIANTS(MAKE_EXAMPLES.out.examples)
    POSTPROCESS(
        CALL_VARIANTS.out,
        MAKE_EXAMPLES.out.cvo,
        file(params.ref),
        file(params.ref + ".fai")
    )
}
