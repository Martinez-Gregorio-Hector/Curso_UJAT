#!/bin/bash

start=$(date +%s)

############################ MANIFEST ############################ 
# Hacer una carpeta
mkdir data

# generamos un archivo con dos columnas
echo -e "sample-id\tabsolute-filepath" > data/manifest.tsv

# llenar el archivo con la información correcta
for f in ensamblados/*fastq
do
    n=$(basename "$f" _cutadapt.assembled.fastq)
    echo -e "${n}\t$PWD/$f"
done >> data/manifest.tsv

############################ METADATA############################ 
# generamos un archivo con tres columnas
echo -e "sample-id\trun_prefix" > data/metadata.txt

# llenar el archivo con la información correcta
for f in ensamblados/*fastq
do
    n=$(basename "$f" _cutadapt.assembled.fastq)
    echo -e "${n}\t$(basename "$f")"
done >> data/metadata.txt


end=`date +%s`
runtime=$((end-start))
echo 'run time = ' $runtime'(sec)'

echo done ......
