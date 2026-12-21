# DeepSomatic quickstart pipeline

Somatic mutations are mutations that develop in the DNA after fertilization
and accumulate over time, some of which drive cancer. This project uses
DeepSomatic (Park et al., 2024) to find somatic variants in tumor sequencing
data, using a matched normal sample to subtract the patient's inherited
germline variants. Real somatic variants are rare, hidden among sequencing
noise and germline lookalikes, which makes this a needle-in-a-haystack
problem: in this quickstart data, 2 true calls among 292 candidate sites.
The analysis is packaged with Docker and Nextflow so that anyone, on any
machine, can rerun it and get identical results, and the calls are validated
against the SEQC2 consortium truth set.

Built as a learning project: one paper, one pipeline, reproducible end to end.

## Requirements

- Docker (Docker Desktop on Mac/Windows), with ~15 GB free disk:
  the DeepSomatic image is ~11 GB unpacked, plus ~300 MB of test data
- Nextflow (installed here via conda: `conda install -c bioconda nextflow`)
- git
- Internet access for the first run (image and data downloads)

Apple Silicon note: the DeepSomatic image is amd64-only. Docker Desktop's
Rosetta emulation handles this, and `nextflow.config` already passes
`--platform linux/amd64`, so no extra setup is needed.

## How to run

    git clone https://github.com/Aashnaa25/deepsomatic-course.git
    cd deepsomatic-course
    bash scripts/download_data.sh
    nextflow run main.nf

Results land in `results/`. Rerun on a different region:
`nextflow run main.nf --region chr1:5,000,000-5,100,000`

## Results and validation

On the quick-start data (a 100 kb window of chromosome 1 from the HCC1395
breast cancer cell line), DeepSomatic evaluated 292 candidate sites and
called 2 somatic variants; the other 290 were classified as reference or
sequencing noise. The manual Docker run and the Nextflow pipeline produced
byte-identical calls.

To check correctness rather than just reproducibility, both calls were
compared against the SEQC2 consortium truth set, which certifies the real
somatic mutations in this cell line from dozens of independent sequencing
runs:

- chr1:10019468 C>G: present in the truth set as high-confidence somatic
  (63 consortium submissions agree) -> true positive
- chr1:10089177 T>G: falls outside the truth set's confident regions, in a
  21-base gap the consortium declined to judge -> unscored, not proven wrong

Verdict: 1 certified true positive, 1 unscored, 0 false positives. The same
procedure, scaled genome-wide, is how the DeepSomatic paper computes its
precision and recall benchmarks.

## Limitations

This project runs DeepSomatic on a deliberately easy case, and real clinical
use differs in ways that matter:

- Validation here leans on the SEQC2 truth set; a real patient has no truth
  set at all, and variants outside the consortium's confident regions, like
  one of this project's two calls, can't be judged.
- Only a 100 kb slice of chr1 was analyzed; a whole genome means millions of
  candidate sites, hours of compute, and far more opportunities for false
  positives.
- HCC1395 is a clean, high-purity cell line. Real tumor biopsies are a mix
  of tumor and normal cells, which dilutes variant allele fractions toward
  the noise floor, and FFPE-preserved or degraded samples add artifacts.
- Many clinical samples have no matched normal, forcing the harder and less
  accurate tumor-only mode.


