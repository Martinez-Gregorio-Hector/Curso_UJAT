# Pipeline bioinformático para la identificación taxonómica de bacterias mediante QIIME2

Estructura del curso-taller

   1. Archivos fastq y calidad de las lecturas de secuenciación masiva
   2. Tema de estudio: cáncer colorrectal
   3. Descarga de archivos, análisis de calidad y ensamblado de lecturas
   4. Análisis con QIIME2 
   5. PICRUSt
      
## 1. Archivos fastq y calidad de las lecturas de secuenciación masiva

### Archivos fasta o formato de Pearson
Antes de entender y analizar los archivos de la secuenciación masiva, vamos a revisar primero el formato **[fasta o Person](https://www.bioinformatics.nl/tools/crab_fasta.html)**

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/fasta.png? raw=true" alt="shell" width="1000" height="600">
</p>

### Características del archivo fastq

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Fastq1.png? raw=true" alt="shell" width="1000" height="600">
</p>

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Fastq2.png? raw=true" alt="shell" width="1000" height="600">
</p>

**Demostración con un archivo fastq**

### Encabezado del archivo fastq

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/EncabezadoFastq.png? raw=true" alt="shell" width="1000" height="600">
</p>

### Información de la calidad de las lecturas crudas

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/ASCII.png? raw=true" alt="shell" width="1000" height="600">
</p>

### Nivel de calidad Phred 

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Phred.png? raw=true" alt="shell" width="1000" height="600">
</p>

### Diagrama de cajas y bigotes

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/BoxPlot.svg? raw=true" alt="shell" width="600" height="600">
</p>

### Revisión de resultado FastQC y multiQC

**[FastQC](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/)**

* **[FastQC_bueno](https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/tree/main/PresentacionesEnClase_Bioinformatica/FastQC_MultiQC/good_sequence_short_fastqc.html)**
* **[FastQC_malo](https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/tree/main/PresentacionesEnClase_Bioinformatica/FastQC_MultiQC/bad_sequence_fastqc.html)**

**[MultiQC](https://github.com/MultiQC/MultiQC)**

* **[MultiQC](https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/tree/main/PresentacionesEnClase_Bioinformatica/FastQC_MultiQC/multiqc_report_despues.html)**


## 2. Tema de estudio: cáncer colorrectal

**Objetivo del estudio**: [Sukjung_Choi_2021](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/PaperBioinformatica/Sukjung_Choi_2021.pdf) analizan el microbioma de 51 pacientes con cáncer colorrectal - muestra tumoral y tejido adyacente - usando la región V3-V4 del *gen 16S rRNA* para caracterizar y comparar la composición taxonómica de las comunidades bacterianas presentes en ambos tipos de tejido.


**Diversidad bacteriana de tejidos normales y tejido tumoral en pacientes con cáncer colorrectal**

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/FigurasRepositorio/12967_2021_3154_Fig1_HTML.webp? raw=true" alt="shell" width="1000" height="600">
</p>


**Composición bacteriana asociado al cáncer colorrectal**

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/FigurasRepositorio/12967_2021_3154_Fig2_HTML.webp? raw=true" alt="shell" width="1000" height="600">
</p>

**Vías funcionales predichas a partir de bacterias enriquecidas en tejido tumoral y en tejido normal**
<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/FigurasRepositorio/12967_2021_3154_Fig3_HTML.webp? raw=true" alt="shell" width="1000" height="600">
</p>

## 3. Descarga de archivos, análisis de calidad y ensamblado de lecturas

### Pipeline bioinformático

Antes de descargar los datos de secuenciación masiva e instalación de programas, describiremos brevemente los algoritmos y pipelines que se usarán para la identificación taxonómica de las bacterias presentes en los tumores colorrectales.


<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/AlgoritmoPipeline.png? raw=true" alt="shell" width="1000" height="600">
</p>


<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/AlgoritmoPipeline2.png? raw=true" alt="shell" width="1000" height="600">
</p>

### Algoritmos que se usarán para el análisis del microbioma

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/PipelineBioinformatico.svg? raw=true" alt="shell" width="1000" height="600">
</p>

i) Descargar base de datos: **SRA Toolkit**
   
ii) Evaluación de la calidad del llamado de bases: **fastQC** y **Multiqc**

iii) Recorte de adaptadores con **cutadapt**

iv) Ensamble de lecturas pareadas: **PEAR**

v) Identificación taxonómica: **QIIME2**

vi) Análisis de vías funcionales: **Picrust**

### i) Descargar base de datos con SRA Toolkit

Antes de empezar a empezar a trabajar con QIIME2 vamos a descargar los archivos que usaremos en este curso. Revisa el artículo de [Sukjung_Choi_2021](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/PaperBioinformatica/Sukjung_Choi_2021.pdf) y encontrarás antes de las referencias una sección que se llama **Availability of data and materials**. En esta sección puedes encontrar el número de acceso **PRJNA743150** para descargar las secuencias en la base de datos de [NCBI](https://www.ncbi.nlm.nih.gov/). La mayoría de los programas que vas a utilizar ya vienen instalados en el servidor del laboratorio nacional, si alguien quiere instalarlo en su computadora lo puede hacer siguiendo las instrucciones de como instalar [SRA Toolkit](https://github.com/ncbi/sra-tools/wiki/02.-Installing-SRA-Toolkit).


Para descargar los archivos fastq vamos a seguir este página [SRA](https://www.ncbi.nlm.nih.gov/sra/docs/sradownload/). 

El instructor te proporcionara la dirección IP del servidor y la contraseña para que puedas ingresar. Solamente está permitido ingresar al servidor durante el curso. Vas a trabajar en el siguiente directorio: **/home/lab13/Documents/Curso_UJAT**. 

Crear una carpeta con tu nombre, por ejemplo, HectorMartinez o HMG. Ingresar a la carpeta creada

**Primer paso**

Tenemos que generar un archivo con el nombre de **SraAccList.txt** usando el comando de **vim** o **nano**.

```
SRR15018640
SRR15018641
SRR15018642
```

**Segundo paso**

Una vez que termines de crear el archivo **SraAccList.txt** vamos a crear un bash scripting para descargar estas secuencias con el nombre de **download.sh**

```
#!/bin/bash

# Descargamos la secuencia en formato sra
prefetch --option-file SraAccList.txt

# Convertir sra en formato fastq
fasterq-dump --split-files SRR*

# Hacer un director
mkdir raw_data

# Mover los archivos fastq a raw_data
mv *fastq raw_data

# Eliminar los archivos SRR para liberar espacio en el servidor
rm -rf SRR*

# Imprimir que ya terminó
echo "done"
```

Dale permiso a tu bash scripting usando 

```
chmod u+x download.sh
```

Ejecuta tu script con  

```
./download.sh 
```

Puedes ver el contenido de **raw_data** con el comando **ls -lh**

```
ls -lh raw_data/

## -rw-rw-r-- 1 lab13 lab13  94M Nov 10 21:18 SRR15018640_1.fastq
## -rw-rw-r-- 1 lab13 lab13  94M Nov 10 21:18 SRR15018640_2.fastq
## -rw-rw-r-- 1 lab13 lab13 108M Nov 10 21:18 SRR15018641_1.fastq
## -rw-rw-r-- 1 lab13 lab13 108M Nov 10 21:18 SRR15018641_2.fastq
## -rw-rw-r-- 1 lab13 lab13 114M Nov 10 21:18 SRR15018642_1.fastq
## -rw-rw-r-- 1 lab13 lab13 115M Nov 10 21:18 SRR15018642_2.fastq
```

### ii) Evaluación de la calidad del llamado de bases: fastQC y Multiqc

Si no tienes descargados estos programas, puedes seguir esta liga para su descarga: [FastQC](https://github.com/s-andrews/FastQC/tree/master) y [MultiQC](https://github.com/MultiQC/MultiQC)

Vamos a crear un bash scripting para realizar la evaluación de la calidad del llamado de bases **Calidad1.sh**. Antes de correr los programas verificamos si están instalados en el servidor.

```
fastqc --help

##            FastQC - A high throughput sequence QC analysis tool

## SYNOPSIS

##	fastqc seqfile1 seqfile2 .. seqfileN

##    fastqc [-o output dir] [--(no)extract] [-f fastq|bam|sam] 
#"#           [-c contaminant file] seqfile1 .. seqfileN


multiqc --help
                                                                                              
## /// MultiQC 🔍 v1.35                                                                         
                                                                                              
## Usage: multiqc [OPTIONS] [ANALYSIS DIRECTORY]                                                
                                                                                              
## MultiQC aggregates results from bioinformatics analyses across many samples into a single    
## report.                          
```

Hacemos el bash scripting con **vim** o **nano** y hacerlo ejecutable

```
#!/bin/bash 
mkdir QC_AntesDelEnsamble

### Correr FastQC
fastqc raw_data/* -o QC_AntesDelEnsamble/

### Correr MultiQC
multiqc QC_AntesDelEnsamble/ -o QC_AntesDelEnsamble/
```

Descarga los archivos **multiqc_report.html** que esta en la carpeta de QC_AntesDelEnsamble usando línea de comandos o con mobaxterm

```
# Entrar a la carpeta de raw_data
cd QC_AntesDelEnsamble/

# Ver el directorio de trabajo
pwd
/home/lab13/Documents/Curso_UJAT/MAGH/QC_AntesDelEnsamble

# Abrir una terminal nueva para descargar el archivo multiqc_report.html
scp -r lab13@XXX.XXXX.XXX.XXXX:/home/lab13/Documents/Curso_UJAT/MAGH/QC_AntesDelEnsamble/multiqc_report.html .
```
**Actividad 1: evalúa la calidad de tus tres lecturas**

**Actividad 2: evalúa la calidad de las 51 pacientes, para esta actividad descarga el archivo en la siguiente [liga](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/Resultados/MultiQC/multiqc_report_AntesDelEnsamble.html)**

### iii) Recorte de adaptadores

Antes de correr **PEAR** revisa tus secuencias e identifica si hay presencia de adaptadores, si los hay, elimínalos con [cutadapt](https://cutadapt.readthedocs.io/en/stable/). Genera un bash scripting con el nombre de cutadapt_delite.sh

```
#!/bin/bash

mkdir raw_data_v2

for i in raw_data/*_1.fastq; do

    sample=$(basename "$i" _1.fastq)
    cutadapt -u 17 -j 20 -o "raw_data_v2/${sample}_cutadapt_1.fastq" "$i"

done


# Procesando archivos reverse

for i in raw_data/*_2.fastq; do

    sample=$(basename "$i" _2.fastq)
    cutadapt -u 21 -j 20 -o "raw_data_v2/${sample}_cutadapt_2.fastq" "$i"

done
```

Dale los permisos para ejecutar el bash scripting


```
chmod u+x cutadapt_delite.sh
```

### iv) Ensambale de lecturas pareadas

Una vez que evaluamos la calidad del llamado de bases de nuestros datos de secuenciación masiva. El siguiente paso es ensamblar la lectura sentido y antisentido antes de correr QIIME2 y lo hacemos con el programa [PEAR](https://academic.oup.com/bioinformatics/article/30/5/614/247231). Para descargar PEAR, consulta la siguiente [liga](https://www.h-its.org/research/cme/software/#).

Vamos a comprobar si PEAR esta instalado en nuestro servidor 

```
pear --help

 ____  _____    _    ____ 
|  _ \| ____|  / \  |  _ \
| |_) |  _|   / _ \ | |_) |
|  __/| |___ / ___ \|  _ <
|_|   |_____/_/   \_\_| \_\
## PEAR v0.9.11 [Nov 5, 2017]  - [+bzlib +zlib]

## Citation - PEAR: a fast and accurate Illumina Paired-End reAd mergeR
## Zhang et al (2014) Bioinformatics 30(5): 614-620 | doi:10.1093/bioinformatics/btt593

## License: Creative Commons Licence
## Bug-reports and requests to: Tomas.Flouri@h-its.org and Jiajie.Zhang@h-its.org

## Usage: pear <options>
## Standard (mandatory):
##  -f, --forward-fastq         <str>     Forward paired-end FASTQ file.
##  -r, --reverse-fastq         <str>     Reverse paired-end FASTQ file.
##  -o, --output                <str>     Output filename.
## Optional:
##  -p, --p-value               <float>   Specify  a p-value for the statistical test. If the computed

```

Para ensamblar nuestras secuencias hacemos un bash scripting llamado **ensamblaje.sh**


```
#!/bin/bash
mkdir ensamblaje

# Ejecutamos el siguiente comando 
fastq=($(ls raw_data_v2/*.fastq))
tLen=${#fastq[@]}
for (( i=0; i<${tLen}; i=i+2));
do
x=${fastq[$i]##*/}
pear -f ${fastq[$i]} -r ${fastq[$i+1]} -o ensamblaje/${x%_*} -j 20 -q 25 --min-overlap 50
done

# Hacer un directorio solo para las lecturas ensambladas
mkdir ensamblados

# Mover las lecturas ensambladas en la carpeta de ensamblados 
mv ensamblaje/*assembled.fastq ensamblados
```

Hacer el script ejecutable y ejecutarlo

```
chmod u+x ensamblaje.sh 
```

Por cada muestra se generan tres archivos:

- **Assembled**: las lecturas que pudo ensamblar (un archivo).

- **Discarded**: lecturas descartadas (un archivo).
  
- **Unassambled**: lecturas que no ensambló por que no se traslaparon (dos archivos).


Revisa cada una de las carpetas creadas **ensamblaje** y **ensamblados**

```
ls -lh ensamblaje/

## total 41M
## -rw-rw-r-- 1 lab13 lab13 186K Nov 11 15:58 SRR15018640.discarded.fastq
## -rw-rw-r-- 1 lab13 lab13 7.9M Nov 11 15:58 SRR15018640.unassembled.forward.fastq
## -rw-rw-r-- 1 lab13 lab13 5.1M Nov 11 15:58 SRR15018640.unassembled.reverse.fastq
## -rw-rw-r-- 1 lab13 lab13 219K Nov 11 16:00 SRR15018641.discarded.fastq
## -rw-rw-r-- 1 lab13 lab13 5.0M Nov 11 16:00 SRR15018641.unassembled.forward.fastq
## -rw-rw-r-- 1 lab13 lab13 3.0M Nov 11 16:00 SRR15018641.unassembled.reverse.fastq
## -rw-rw-r-- 1 lab13 lab13 266K Nov 11 16:02 SRR15018642.discarded.fastq
## -rw-rw-r-- 1 lab13 lab13  12M Nov 11 16:02 SRR15018642.unassembled.forward.fastq
## -rw-rw-r-- 1 lab13 lab13 7.7M Nov 11 16:02 SRR15018642.unassembled.reverse.fastq


ls -lh ensamblados/

## total 334M
## -rw-rw-r-- 1 lab13 lab13  97M Nov 11 15:58 SRR15018640.assembled.fastq
## -rw-rw-r-- 1 lab13 lab13 134M Nov 11 16:00 SRR15018641.assembled.fastq
## -rw-rw-r-- 1 lab13 lab13 104M Nov 11 16:02 SRR15018642.assembled.fastq
```

### Evaluación de la calidad del llamado de bases después del ensamblado

Creamos un segundo bash scripting **Calidad2.sh**

```
#!/bin/bash 
mkdir QC_DespuesDelEnsamble

### Correr FastQC
fastqc ensamblados/* -o QC_DespuesDelEnsamble/

### Correr MultiQC
multiqc QC_DespuesDelEnsamble/ -o QC_DespuesDelEnsamble/
```

El código completo para el análisis se encuentra en la siguiente [liga](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/bin/01_Quality_CutAdapt_PEAR.sh)

Puedes hacer un bash scripting con el nombre de **CalidadPEAR.sh**, dale permiso **chmod u+x CalidadPEAR.sh**. Puedes ejecutar en segundo plano con **nohup bash CalidadPEAR.sh > CalidadPEAR.out&**. Para ir monitoreando el progreso puedes usar **tail -f CalidadPEAR.out**

## 4. Análisis con QIIME2

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/qiime.png? raw=true" alt="shell" width="1000" height="600">
</p>

**[Bolyen et al., 2019](https://www.nature.com/articles/s41587-019-0209-9)**

### Formatos de salida de QIIME2

El algoritmo de **qiime2** proporciona dos tipos de datos **qza** (almacenamiento de información) y **qzv** (visualización). 

### Niveles taxonómicos

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Taxonomic_Rank_Graph.svg? raw=true" alt="shell" width="1000" height="600">
</p>

## Métodos para el estudio del microbioma

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/TecnicasBacterias.svg? raw=true" alt="shell" width="1000" height="600">
</p>

<p align="center">  
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/IlluminaOxford.jpg? raw=true" alt="shell" width="800" height="600">
</p>

### Instalación de QIIME2

La importancia de crear ambientes en [conda](https://sxh1136.quarto.pub/amrflows-metagenomic-data-analysis-course/6.%20Installing%20tools%20with%20Conda.html). Para instalar QIIME2 sigue las siguientes [instrucciones](https://library.qiime2.org/quickstart/qiime2).

Primeramente vemos si tenemos conda instalado

```
conda --help
## usage: conda [-h] [-v] [--no-plugins] [-V] COMMAND ...

## conda is a tool for managing and deploying applications, environments and packages.

## options:
##  -h, --help            Show this help message and exit.
##  -v, --verbose         Can be used multiple times. Once for detailed output, twice for INFO logging, thrice for DEBUG
##                        logging, four times for TRACE logging.
##  --no-plugins          Disable all plugins that are not built into conda.
##  -V, --version         Show the conda version number and exit.
```

Actualizar conda

```
conda update conda
```

Instalar QIIME2 con conda

```
conda env create \
  --name rachis-qiime2-2024.2 \
  --file https://raw.githubusercontent.com/qiime2/distributions/refs/heads/dev/2024.2/amplicon/released/qiime2-amplicon-ubuntu-latest-conda.yml
```

Una vez que se ha instalado QIIME2, podemos verlo con el siguiente comando **env list**

```
conda env list

# conda environments:
#
# * -> active
# + -> frozen
base                 *   /home/lab13/anaconda3
bactopia                 /home/lab13/anaconda3/envs/bactopia
picrust2                 /home/lab13/anaconda3/envs/picrust2
rachis-qiime2-2024.10     /home/lab13/anaconda3/envs/rachis-qiime2-2024.10
rachis-qiime2-2024.2     /home/lab13/anaconda3/envs/rachis-qiime2-2024.2
rachis-qiime2-2026.10     /home/lab13/anaconda3/envs/rachis-qiime2-2026.10
```

Para activar y desactivar el ambiente **rachis-qiime2-2024.2** usamos los siguientes comandos:

```
## Para activar
(base) lab13@lab13-PowerEdge-R730:~/Documents/Curso_UJAT/HectorMartinez$ conda activate rachis-qiime2-2024.2
(rachis-qiime2-2024.2) lab13@lab13-PowerEdge-R730:~/Documents/Curso_UJAT/HectorMartinez$

## Para desactivar
(rachis-qiime2-2024.2) lab13@lab13-PowerEdge-R730:~/Documents/Curso_UJAT/HectorMartinez$ conda deactivate
(base) lab13@lab13-PowerEdge-R730:~/Documents/Curso_UJAT/HectorMartinez$ 
```

### Descarga de bases de datos SILVA

Antes de correr QIIME2 hay que descargar los [clasificadores: SILVA o Greengenes2](https://library.qiime2.org/data-resources?utm_source=chatgpt.com#qiime-2-2020-6-2021-2). O puedes descargar la bases de datos de SILVA en la siguiente [liga](https://www.arb-silva.de/). 

### Generación de archivo manifest.tsv y sample-metadata.txt

Antes de correr QIIME2 hay que generar un carpeta donde almacenaremos nuestros datos: 

* i) **manifest.tsv**
  
* ii) **sample-metadata.txt**

Vamos a generar el archivo **manifest.tsv**. Este archivo tiene que tener dos columnas, en la primera columna tiene que ir el **sample-id** (el nombre de los archivos fastq) y en la segunda columna **absolute-filepath** (la ruta absoluta de los archivos fastq)

```
#!/bin/bash

# Hacer una carpeta
mkdir data

# generamos un archivo con dos columnas
echo -e "sample-id\tabsolute-filepath" > data/manifest.tsv

# llenar el archivo con la información correcta

for f in ensamblados/*fastq
do
    n=$(basename "$f" .assembled.fastq)
    echo -e "${n}\t$PWD/$f"
done >> data/manifest.tsv
```

Vemos el contenido del archivo **manifest.tsv** con **head data/manifest.tsv**

```
head data/manifest.tsv

## sample-id	absolute-filepath
## SRR15018640	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018640.assembled.fastq
## SRR15018641	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018641.assembled.fastq
## SRR15018642	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018642.assembled.fastq
## SRR15018643	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018643.assembled.fastq
## SRR15018644	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018644.assembled.fastq
## SRR15018645	/home/lab13/Documents/Curso_UJAT/HectorMartinez/ensamblados/SRR15018645.assembled.fastq
```

Vamos a generar el archivo **metadata.txt**. Este archivo puede contener el **sample-id**, **run_prefix**, **sample_type**.


```
#!/bin/bash

# generamos un archivo con tres columnas
echo -e "sample-id\trun_prefix\tsample_type" > data/metadata.txt

# llenar el archivo con la información correcta
for f in ensamblados/*fastq
do
    n=$(basename "$f" .assembled.fastq)
    echo -e "${n}\t$(basename "$f")"
done >> data/metadata.txt
```

Vemos el contenido del archivo **metadata.txt** con **head data/metadata.txt**

```
head data/metadata.txt
```

Puedes encontrar el código completo de la generación de metadata y manifest en la siguiente [liga](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/bin/02_Metadata_Manifest.sh)

## QIIME2

Hacer un bash scripting para correr QIIME2 con el editor de **vim qiime2.sh**, dentro del script copiar estos comandos o puedes descargarlo en esta [liga](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/bin/03_QIIME2.sh)

```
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

```

Darle permiso a nuestro script y ejecutarlo en segundo plano

```
# Darle permiso
chmod u+x qiime2.sh

# Ejecutar el script en segundo plano
nohup bash qiime2.sh > qiime2.out&
```

Para monitorear nuestros script podemos usar los siguientes comandos

```
tail -f qiime2.out
```

### Vamos ir analizando paso a paso cada comando

### Importar datos

Consultar la importación de datos [adicionales](https://docs.qiime2.org/2024.10/tutorials/importing/#manifest-file)

```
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

```

Una vez que importaron los datos, podemos examinar su profundidad y su calidad con el comando **qiime demux summarize**. En la carpeta de [resultados](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/tree/main/Resultados/qzv) podrás descargar el archivo **demux_seqs.qza** y visualizarlo con **qiime2 view**


### Control de calidad de las secuencias y feature table

```
qiime dada2 denoise-single \
  --i-demultiplexed-seqs qiime2/qza/demux_seqs.qza \
  --p-trim-left 0 \
  --p-trunc-len 0 \
  --p-n-threads 20 \
  --o-denoising-stats qiime2/qza/dada2_stats.qza \
  --o-representative-sequences qiime2/qza/dada2_rep_set.qza \
  --o-table qiime2/qza/dada2_table.qza 
```

Existen diversas formas de construir una tabla de características en QIIME 2. La primera decisión importante consiste en elegir entre trabajar con unidades taxonómicas operativas (OTU) o con variantes de secuencia de amplicones (ASV). Las OTU se han utilizado ampliamente en la investigación del microbioma desde mediados de la década de 2010; estas agrupan las secuencias en clústeres, ya sea mediante una base de datos de referencia o mediante un proceso *de novo*. 

Las ASV representan un desarrollo más reciente y ofrecen una mayor resolución en la identificación de características que los métodos tradicionales basados ​​en OTU. Las ASV permiten distinguir características basándose en diferencias de un solo nucleótido en secuencias de 400 pb o más; un nivel de resolución que no es posible alcanzar ni siquiera mediante el agrupamiento de OTU con un 99 % de identidad. 

| Característica |               ASV               |             OTU            |
|:--------------:|:-------------------------------:|:--------------------------:|
| Método         | DADA2                           | Agrupamiento por similitud |
| Resolución     | Secuencia exacta                | Secuencias agrupadas       |
| Umbral         | No requiere umbral de similitud | Frecuentemente 97%         |
| Resultado      | Variantes de secuencia          | Grupos de secuencias       |
| Identificador  | ASV_1, ASV_2, etc.              | OTU_1, OTU_2, etc.         |


QIIME 2 genera tres archivos principales en el proceso de denoising:

*   dada2_table.qza	

Feature Table: abundancia de ASV por muestra.

* dada2_rep_set.qza

Secuencias representativas de cada ASV.

* dada2_stats.qza

Estadísticas del procesamiento y filtrado de lecturas.

**¿Para qué sirve el Feature Table?**

Es uno de los archivos más importantes del análisis de microbioma. Se utiliza para:
- Calcular diversidad alfa (Shannon, Simpson, Observed ASVs).
- Calcular diversidad beta (Bray-Curtis, UniFrac).
- Comparar abundancias bacterianas entre grupos.
- Identificar microorganismos diferenciales.
- Realizar análisis de composición y abundancia relativa.

**Visualización de los datos filtrados (denoising)**

Descargar el archivo **dada2_stats.qzv** en la sección de [resultados](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/tree/main/Resultados/qzv) y visualizar con  **qiime2 view**


```
# Para ver los datos filtrados (denoising)
qiime metadata tabulate \
  --m-input-file qiime2/qza/dada2_stats.qza  \
  --o-visualization qiime2/qzv/dada2_stats.qzv
```

**Secuencias representativas**

Descargar el archivo **dada2_rep_set.qzv** en la sección de [resultados](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/tree/main/Resultados/qzv) y visualizar con  **qiime2 view**

```
# Secuencias representativas
qiime feature-table tabulate-seqs \
--i-data qiime2/qza/dada2_rep_set.qza \
--o-visualization qiime2/qzv/dada2_rep_set.qzv
```

**Visualización del feature table**

Descargar el archivo **dada2_table.qzv** en la sección de [resultados](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/tree/main/Resultados/qzv) y visualizar con  **qiime2 view**. 

```
# Para ver el resumen de -Feature table-
qiime feature-table summarize \
    --i-table qiime2/qza/dada2_table.qza \
    --o-feature-frequencies qiime2/qza/feature-frequencies.qza \
    --o-sample-frequencies qiime2/qza/sample-frequencies.qza \
    --o-summary qiime2/qzv/dada2_table.qzv
```

**Clasificación taxonómica**

Hasta ahora, hemos realizado análisis de diversidad  sobre los ASV; es decir, se ha evaluado la similitud entre muestras basándonos exclusivamente en las variantes de secuencia únicas observadas en cada una de ellas. En la mayoría de los experimentos, nos interesa conocer qué taxones microbianos están presentes —identificar los ASV y asignarles «nombres»—. 

Para este análisis, se emplea un clasificador de aprendizaje automático (machine learning) de tipo «naive Bayes» previamente entrenado, diseñado para diferenciar los taxones presentes en el conjunto de referencia SILVA 144 (al 99 % de identidad). 


```
# Clasificación taxónomica de ASVs
qiime feature-classifier classify-sklearn \
  --i-classifier /home/lab13/Documents/Curso_UJAT/reference/silva-138-99-nb-classifier.qza \
  --i-reads qiime2/qza/dada2_rep_set.qza \
  --o-classification qiime2/qza/taxonomy-asv-gg138.qza
```

**Barra de clasificación taxonómica**

```
qiime taxa barplot \
  --i-table qiime2/qza/dada2_table.qza \
  --i-taxonomy qiime2/qza/taxonomy-asv-gg138.qza \
  --m-metadata-file data/metadata.txt \
  --o-visualization qiime2/qzv/taxa-barplots-asv.qzv
```


**Generación de un árbol filogenético para el análisis de la diversidad**

El análisis en QIIME2 permite el uso de árboles filogenéticos para calcular métricas de diversidad, tales como la diversidad filogenética de Faith (Faith’s Phylogenetic Diversity) y la distancia UniFrac. 

```
qiime phylogeny align-to-tree-mafft-fasttree \
  --i-sequences qiime2/qza/dada2_rep_set.qza \
  --o-alignment qiime2/qza/aligned-rep-seqs.qza \
  --o-masked-alignment qiime2/qza/masked-aligned-rep-seqs.qza \
  --o-tree qiime2/qza/unrooted-tree.qza \
  --o-rooted-tree qiime2/qza/rooted-tree.qza
```

**Rarefacción  y selección de una profundidad de rarefacción**

Ahora disponemos de una **feature table** (matriz de observaciones) de ASVs en cada muestra, junto con un árbol filogenético que representa dichos ASVs; por lo tanto, estamos casi listos para llevar a cabo diversos análisis de diversidad microbiana. Antes de realizar el análisis de diversidad microbiana tenemos que normalizar nuestros datos para compensar las diferencias en la profundidad de secuenciación entre las muestras.

Aunque la profundidad de secuenciación en una muestra de microbioma no guarda una relación directa con la biomasa original de la comunidad, la profundidad de secuenciación relativa influye considerablemente en las comunidades observadas [Weiss et al., 2017](https://link.springer.com/article/10.1186/s40168-017-0237-y). Por consiguiente, para la mayoría de las métricas de diversidad, resulta necesario aplicar un método de normalización.

La rarefacción es un método de normalización basado en el submuestreo sin reemplazo, utilizado habitualmente para abordar el problema de la diferencia en la profundidad de secuenciación. Este proceso consta de dos etapas: primero, se eliminan de la tabla de características aquellas muestras que presentan una profundidad inferior al umbral de rarefacción establecido. A continuación, se realiza un submuestreo sin reemplazo de todas las muestras restantes hasta alcanzar la profundidad de secuenciación especificada. Seleccionar un umbral de rarefacción adecuado para los análisis de diversidad es un paso importante, aunque a veces complejo. 

```
qiime diversity alpha-rarefaction \
  --i-table qiime2/qza/dada2_table.qza \
  --i-phylogeny qiime2/qza/rooted-tree.qza \
  --p-max-depth 190000 \
  --m-metadata-file data/metadata.txt \
  --o-visualization qiime2/qzv/alpha-rarefaction.qzv
```

## 5. PICRUSt

De los datos de microbioma podemos predecir [vías metabólicas](https://www.nature.com/articles/s41587-020-0548-6). Después del análisis con QIIME2 podemos exportar los datos para analizar vías funcionales. Puedes crear un bash scripting, darle los permisos y ejecutar los códigos. Los códigos también los encuentras en la carpeta de [bin](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/tree/main/bin)

```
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
```

Las especificaciones para instalar PICRUSt viene en la siguiente [liga](https://github.com/picrust/picrust2/wiki/Installation). Para instalar PICRUSt tiene que instalar mamba primeramente con conda

```
# Instalar Mamba (si todavía no lo tienes)
conda install -n base -c conda-forge mamba
```

Una vez instalado mamba, instalamos [PICRUSt)(https://github.com/picrust/picrust2/wiki/Installation). Corremos PICRUSt para la generación de los vías metabólicas

```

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

```

## Trabajo final (por equipo o individual)

1. Instalar [miniconda](https://www.anaconda.com/download)
2. Instalar QIIME2 y PICRUSt
3. Descargar los datos de **16S rRNA** de 20 muestras en la siguiente [liga](https://drive.google.com/drive/folders/1elHbMDToi6hYomYkTCgWX_sq_cKWrKGt?usp=sharing)
4. Correr QIIME2 y PICURSt para generar los archivos qza, qzv y la predicción de las vías funcionales.
5. Revisa [microeco](https://chiliubio.github.io/microeco_tutorial/) e instala las librerías que usaremos en la siguiente clase
6. De todo lo aprendido como lo integrarías a tu trabajo de investigación
