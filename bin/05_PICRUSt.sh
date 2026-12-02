
#!/bin/bash

start=$(date +%s)

#### Inicializar Mamba en la terminal actual

eval "$(mamba shell hook --shell bash)"

#### Activar mamba

mamba activate picrust2

picrust2_pipeline.py \
  -s PICRUSt/picrust_sequences/dna-sequences.fasta \
  -i PICRUSt/picrust_table/feature-table.biom \
  -o picrust2_results \
  -p 20

end=`date +%s`
runtime=$((end-start))
echo 'run time = ' $runtime'(sec)'

echo done ......
