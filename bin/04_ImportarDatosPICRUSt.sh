#!/bin/bash

start=$(date +%s)

mkdir -p qiime2/qzv qiime2/qza

# Inicializar Conda
source "$(conda info --base)/etc/profile.d/conda.sh"

# Activar entorno
conda activate rachis-qiime2-2024.2

qiime tools export \
  --input-path qiime2/qza/dada2_table.qza \
  --output-path PICRUSt/picrust_table


qiime tools export \
  --input-path qiime2/qza/dada2_rep_set.qza  \
  --output-path PICRUSt/picrust_sequences

end=`date +%s`
runtime=$((end-start))
echo 'run time = ' $runtime'(sec)'

echo done ......