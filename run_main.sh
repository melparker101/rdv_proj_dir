#!/bin/bash

echo "Running virus diagnostics: metagenomics pipeline..."

nextflow run /home/melody/software/respiratory_virus_diagnostics \
      --inputFastq data/samples \
      -resume \
      --outDir output \
      --dbDir /home/melody/dbs \
      -with-report -with-trace -profile conda,mmmtower \
      -with-dag

mkdir -p reports
mv trace-* reports/
mv report-* reports/
mv dag-* reports/
