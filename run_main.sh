#!/bin/bash

echo "Running virus diagnostics: metagenomics pipeline..."

nextflow run /well/bag/users/vbr851/software/respiratory_diagnostics \
      --inputFastq data/samples \
      -resume \
      --outDir output \
      -with-report -with-trace -profile conda,bmrc \
      -with-dag

mkdir -p reports
mv trace-* reports/
mv report-* reports/
mv dag-* reports/
