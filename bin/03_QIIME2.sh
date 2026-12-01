#!/bin/bash

start=$(date +%s)

mkdir -p qiime2/qzv qiime2/qza

# Inicializar Conda
source "$(conda info --base)/etc/profile.d/conda.sh"

# Activar entorno
conda activate rachis-qiime2-2024.2

# Importar datos
qiime tools import \
--input-path data/manifest.tsv \
--type 'SampleData[SequencesWithQuality]' \
--input-format SingleEndFastqManifestPhred33V2 \
--output-path qiime2/qza/demux_seqs.qza

# Para ver las lecturas y la calidad de los datos importados
qiime demux summarize \
--i-data qiime2/qza/demux_seqs.qza \
--o-visualization qiime2/qzv/demux_seqs.qzv

# Control de calidad de las secuencias and feature table
qiime dada2 denoise-single \
  --i-demultiplexed-seqs qiime2/qza/demux_seqs.qza \
  --p-trim-left 0 \
  --p-trunc-len 0 \
  --p-n-threads 20 \
  --o-denoising-stats qiime2/qza/dada2_stats.qza \
  --o-representative-sequences qiime2/qza/dada2_rep_set.qza \
  --o-table qiime2/qza/dada2_table.qza 

# Para ver los datos filtrados (denoising)
qiime metadata tabulate \
  --m-input-file qiime2/qza/dada2_stats.qza  \
  --o-visualization qiime2/qzv/dada2_stats.qzv

# Para ver el resumen de -Feature table-
qiime feature-table summarize \
    --i-table qiime2/qza/dada2_table.qza \
    --o-feature-frequencies qiime2/qza/feature-frequencies.qza \
    --o-sample-frequencies qiime2/qza/sample-frequencies.qza \
    --o-summary qiime2/qzv/dada2_table.qzv

# Secuencias representativas
qiime feature-table tabulate-seqs \
--i-data qiime2/qza/dada2_rep_set.qza \
--o-visualization qiime2/qzv/dada2_rep_set.qzv

# Clasificación taxónomica de ASVs
qiime feature-classifier classify-sklearn \
  --i-classifier /home/lab13/Documents/Curso_UJAT/reference/silva-138-99-nb-classifier.qza \
  --i-reads qiime2/qza/dada2_rep_set.qza \
  --o-classification qiime2/qza/taxonomy-asv-gg138.qza

qiime taxa barplot \
  --i-table qiime2/qza/dada2_table.qza \
  --i-taxonomy qiime2/qza/taxonomy-asv-gg138.qza \
  --m-metadata-file data/metadata.txt \
  --o-visualization qiime2/qzv/taxa-barplots-asv.qzv

# Filogenia
qiime phylogeny align-to-tree-mafft-fasttree \
  --i-sequences qiime2/qza/dada2_rep_set.qza \
  --o-alignment qiime2/qza/aligned-rep-seqs.qza \
  --o-masked-alignment qiime2/qza/masked-aligned-rep-seqs.qza \
  --o-tree qiime2/qza/unrooted-tree.qza \
  --o-rooted-tree qiime2/qza/rooted-tree.qza

# Rarefaction
qiime diversity alpha-rarefaction \
  --i-table qiime2/qza/dada2_table.qza \
  --i-phylogeny qiime2/qza/rooted-tree.qza \
  --p-max-depth 190000 \
  --m-metadata-file data/metadata.txt \
  --o-visualization qiime2/qzv/alpha-rarefaction.qzv

end=`date +%s`
runtime=$((end-start))
echo 'run time = ' $runtime'(sec)'

echo done ......
