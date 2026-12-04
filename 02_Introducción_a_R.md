# Introducción a R

## 1. Instalación de R, paqueterías y recomendaciones globales

### Descarga de R

R es el motor; RStudio es el tablero donde lo manejas. Necesitas los dos, y en ese orden: **primero R, después RStudio**. Si instalas RStudio sin R, no va a encontrar el motor.

- R (versión más reciente): https://cran.rstudio.com/
- RStudio Desktop (versión más reciente): https://docs.posit.co/ide/user/download.html
NOTA: De preferencia llegar a la sesión con R y RStudio instalados. 

### Misión de R

“La misión de RStudio es crear software gratuito y de código abierto para ciencia de datos, investigación científica y comunicación técnica. Hacemos esto para mejorar la producción y el consumo de conocimiento por parte de todos, independientemente de los medios económicos, y para facilitar la colaboración y la investigación reproducible, las cuales son críticas”

### Primeros consejos para iniciar

Al abrir RStudio la consola nos arroja el mensaje que se muestra a continuación en la imagen. En este mensaje nos indica la versión de R que tenemos instalada y la plataforma en la que estamos trabajando. 

Para citar R en alguna publicación basta con usar la función **citation()**. Y para conocer a todo el equipo detrás del desarrollo de R, puedes consultarlo con la función **contributors()**. 

R y RStudio están diseñados para que muchas personas puedan aprenderlo desde cero, con tan solo este primer mensaje todo usuario podría empezar a aprender R; para empezar a aprender R intenta usar la función en tu consola de **help.start()** con el cual se desplegará un menú en HTML con todos los manuales para aprender a usar R, también aparecerán los manuales de todas las paqueterías del repositorio de CRAN (The Comprehensive R archive Network) así como enlaces a noticias del mundo de R.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/blob/main/Unidad2/FigurasUnidad2/RStudio1.png? raw=true" alt="shell" width="600" height="400">
</p>

### La interfaz gráfica de RStudio

RStudio es un entorno de desarrollo integrado (IDE) para R. Su interfaz gráfica incluye 4 paneles principales:

1. **Editor de scripts** (arriba izquierda): donde escribes y guardas tu código (.R).
2. **Consola** (abajo izquierda): donde corre el código.
3. **Environment / History / Connections / Git** (arriba derecha): el Environment lista las variables que tienes guardadas. 
4. **Files / Plots / Packages / Help / Viewer** (abajo derecha): archivos, gráficas, paquetes instalados y ayuda.

<p align="center">
 <img width="1917" height="1140" alt="Captura de pantalla 2026-11-27 002000" src="https://github.com/user-attachments/assets/15e36a18-02f2-4ea9-8c43-d19fc64799e3" />
</p>

### Opciones globales

Las opciones globales (Global Options…) nos permitirán cambiar aspectos visuales de la organización de la interfaz gráfica. Para acceder a estas opciones debemos ir a **Tools > Global Options**.

### Actividad (1 min)

> Explora el menú de **Global Options**
> Entra a Tools > Global Options > Appearance,
> Sube el tamaño de letra a 14 y cierra. Todos deberíamos ver lo mismo.

<p align="center">
  <img width="1917" height="1135" alt="image" src="https://github.com/user-attachments/assets/6f0cea20-8070-43dc-8ad6-ff930337323f" />
</p>

### Archivos de RStudio

File > New File muestra todo lo que RStudio puede crear. El archivo más usado para desarrollar código en R es **R Script**. Aún así RStudio nos permite hacer reportes de nuestros código con **R Notebook** y **R Markdown**.

RStudio también hace apps web con **Shiny Web App**, generar APIs con **Plumber API**, editar código en **HTML**, **C**, **C++**, **Python**, **CSS**, **JavaScript**, **Shell**, entre otros. 

<p align="center">
  <img width="1916" height="1132" alt="image" src="https://github.com/user-attachments/assets/46429768-7574-47b9-94df-28a70a7f46fd" />
</p>

### Actividad (3 min)

> File > New File > R Script. Escribe estas tres líneas,
> guarda el archivo como `prueba.R` en la carpeta `script/` y corre cada línea
> con `Ctrl + Enter`:
> ```r
> # Mi primer script
> 2 + 2
> "Hola, R"
> ```

<p align="center">
  <img width="1012" height="1128" alt="Captura de pantalla 2026-11-27 120910" src="https://github.com/user-attachments/assets/ae0acf6f-5eb6-4eeb-848a-e5380809bcd3" />
</p>

> **Pregunta:** ¿Qué diferencia hay entre lo que ves en el editor y lo que ves en la consola?
> El editor es donde escribes y guardas; la consola es donde R responde, se ejecuta al instante y no se guarda al cerrar.

### Instalación de librerías

Un paquete es código que alguien más ya escribió.
La mayoría vive en CRAN (Red Integral de Archivos de R), el repositorio oficial de R.
**Instalar NO es lo mismo que cargar.**
Para instalar un paquete desde CRAN, utilizamos la función **install.packages()**:

- `install.packages("readr")` — se hace **una sola vez** en la vida de tu computadora. Es como comprar el libro.
- `library(readr)` — se hace **cada vez** que abres RStudio. Es como abrir el libro para leerlo.

```r
install.packages("readr")          # una vez
library(readr)                     # cada sesión
```

Este comando instala el paquete **readr**, que permite leer archivos CSV y otros formatos de archivo planos. Asegúrese de escribir el nombre del paquete entre comillas.

```
install.packages("readr", dependencies=TRUE)
```

También puede instalar varios paquetes a la vez pasando un vector de caracteres **(c())**:

```
install.packages(c("readr", "ggplot2", "tidyr"))
```

**NOTA:** Al instalar, R imprime mucho texto (descarga, dependencias, "DONE"). No es un error. Y ggplot2 puede tardar 2-3 minutos: no cierres RStudio.

### Actividad (5 min)

> Corre esto en tu script y observa cada paso.

> ``` r
> install.packages("MASS", dependencies=TRUE)
> library(MASS)
> data(cats)
> View(cats)
> table(cats$Sex)
> str (cats)
> ```

¿Qué hace cada línea?:

1. Instala el paquete (una vez).
<p align="center">
  <img width="1901" height="1126" alt="Captura de pantalla 2026-11-27 124804" src="https://github.com/user-attachments/assets/651b172d-1e28-4299-9adf-171abf53d52c" />
</p>

2. Lo carga en esta sesión.
<p align="center">
  <img width="1916" height="1132" alt="Captura de pantalla 2026-11-27 125320" src="https://github.com/user-attachments/assets/c070981a-e6c1-4903-807f-ecc73570ba56" />
</p>

3. Carga el dataset `cats`: peso corporal y del corazón de 144 gatos.

4. Lo abre como hoja de cálculo.
   Ojo: `View()` abre la pestaña arriba a la izquierda, donde estaba tu script. No se perdió, está en otra pestaña.

<p align="center">
  <img width="1917" height="1131" alt="Captura de pantalla 2026-11-27 125607" src="https://github.com/user-attachments/assets/c3884cee-4672-455b-a0bd-8ebfabd73485" />
</p>

5. Cuenta cuántos gatos hay de cada sexo. El `$` significa "la columna `Sex` del objeto `cats`".

<p align="center">
  <img width="1912" height="1140" alt="Captura de pantalla 2026-11-26 171602" src="https://github.com/user-attachments/assets/54a10a7e-aab1-4309-97a1-2f036ce007e5" />
</p>

6. `str()` te dice qué tipo de objeto es y qué columnas tiene.

<p align="center">
  <img width="1912" height="1135" alt="Captura de pantalla 2026-11-27 184322" src="https://github.com/user-attachments/assets/6f59d8b2-d29a-4068-96c9-80dfbdc46292" />
</p>

> **Preguntas:**
> ¿Qué sucede al ejecutar data(cats) y View(cats)?
> ¿Cuántas filas y columnas tiene `cats`?
> ¿Qué tipo de objeto es?

### Actividad (5 min)

> Hagamos una gráfica.

> ``` r 
> install.packages("ggplot2", dependencies=TRUE)
> library(ggplot2)
> ggplot(cats, aes(x = Sex)) + 
>    geom_bar(fill = "orange", color = "black") + theme_classic() 
> ```

<p align="center">
  <img width="1907" height="1131" alt="image" src="https://github.com/user-attachments/assets/9e5dbcf0-d7a7-42d4-86d3-5bea3d37f391" />
</p>

Si quisiéramos que cada barra tenga un color distinto:

> ``` r 
> install.packages("ggplot2", dependencies=TRUE)
> library(ggplot2)
> ggplot(cats, aes(x = Sex, fill = Sex)) + 
>    geom_bar(color = "black") +
>    scale_fill_manual (values = c("orange", "blue")) +
>    theme_classic() 
> ```
<p align="center">
  <img width="1916" height="1132" alt="image" src="https://github.com/user-attachments/assets/130b3c33-2976-4bee-9fcf-4a5c6da0bc3f" />
</p>

### Actividad (2 min)

> 1. Session > Restart R.
> 2. Corre solo `data(cats)`. **¿Qué pasó?** R no encuentra `cats`.
> 3. Ahora corre `library(MASS)` y vuelve a correr `data(cats)`. **¿Por qué ahora sí funciona?**

<p align="center">
  <img width="1007" height="1135" alt="Captura de pantalla 2026-11-27 191726" src="https://github.com/user-attachments/assets/ac6a0579-116d-434f-87ec-99870038bfc9" />
</p>

### Installing R Packages from GitHub


Algunos paquetes de R no están en CRAN, pero sí están disponibles en GitHub. Estos paquetes suelen estar en desarrollo o ofrecen funciones que aún no están disponibles en CRAN.

Para instalar un paquete desde GitHub, use el paquete **{remotes}**:

> ``` r
> install.packages("remotes")
> remotes::install_github("r-lib/here")
> library(here)
> ```

### Instalación de paquetes R desde un archivo local

Si has descargado un paquete a tu ordenador, puedes instalarlo así:

> ``` r
> install.packages(/Users/YourName/Downloads/abc_2.1.zip", repos = NULL, type = "source")
> ```

En Mac o Linux la ruta se ve distinta (/Users/tu_nombre/...). Lo importante es que la ruta vaya entre comillas y que repos = NULL le diga a R que no busque en internet.

### Instalación de paquetes desde Bioconductor

Bioconductor es un repositorio especializado en análisis de datos biológicos: genómica, transcriptómica, secuenciación.

Ejemplo de instalación de [MutationalPattern](https://www.bioconductor.org/packages/release/bioc/html/MutationalPatterns.html)

> ``` r
> if (!require("BiocManager", quietly = TRUE))
>    install.packages("BiocManager")
> BiocManager::install("MutationalPatterns")
> ```

**NOTA:** Los paquetes de Bioconductor tardan mucho más que los de CRAN (a veces 10 minutos o más). **NO** instalar en vivo durante la clase.

### Flujos de trabajo con proyectos de RStudio

Un proyecto de RStudio es una carpeta con un archivo `.Rproj` adentro. Al ejecutarlo hará 3 cosas:

1. Se abre RStudio en una sesión nueva.
2. La carpeta del proyecto se vuelve tu **directorio de trabajo**.
3. Todos los archivos se leen y guardan relativos a esa carpeta.

**¿Para qué sirve?** Para que tus rutas funcionen en cualquier computadora. Si usas rutas relativas (data/cats.csv) en vez de absolutas (C:/Users/YourUser/...), tu script funciona igual en tu laptop y en la de tu compañero, sin cambiar nada.

### ¿Cómo generamos un proyecto de RStudio?

Creando un proyecto en un directorio nuevo.

**File > New project > New Directory > New Project**.

1. Asigna un nombre a tu proyecto, sin espacios y sin caracteres especiales.
2. Selecciona la ubicación donde crearás el nuevo directorio.
3. Selecciona la opción **Open in New Session**.
4. Oprime **Create Project**.

### Actividad (5 min)

> 1. Crea un proyecto llamado `curso_r` con los pasos de arriba.

<p align="center">  
  <img width="771" height="866" alt="image" src="https://github.com/user-attachments/assets/eb5d60ca-b8c5-461e-857a-ad04efc614db" />
</p>

> 2. En el panel Files (abajo a la derecha), crea tres carpetas: **`script`**, **`data`** y **`plot`**.

<p align="center">  
  <img width="1910" height="1135" alt="Captura de pantalla 2026-11-27 194255" src="https://github.com/user-attachments/assets/901ee19d-5bd6-4c7c-bdc8-373cf355966d" />
</p>

> 3. Guarda tu prueba.R dentro de script/.

**Verificar:** Arriba de la consola debe decir curso_r. Si dice otra cosa, no estás dentro del proyecto.

### Nombre de archivos

Los nombres importan. Un buen nombre es:

- Amigables para computadoras.
- Amigables para humanos.
- Se ordenan convenientemente.

### Amigable para computadoras (no sólo R)

## Es fácil usar expresiones regulares y globbing

- Evitar espacios, puntuación, acentos, caracteres especiales, uso de mayúsculas y minúsculas.

### Es fácil operar sobre ellos

- Usa guiones bajos (_) para separar metadatos que puedas extraer después.
- Usa guiones medios (-) dentro de una palabra para que se lea fácil.

### Amigables para humanos

- Los nombres contienen información.
- Los nombres dan contexto.

###  Se ordenan convenientemente

- Incluye un componente numérico.
- Usa ceros para tener una longitud constante, un orden ventajoso:
  `muestra_01`, `muestra_02`, `...`, `muestra_10`.

- Usa el estándar **ISO 8601** para fechas: `aaa-mm-dd`.
  
### Ejemplo
<p align="center">  
  <img width="1212" height="337" alt="image" src="https://github.com/user-attachments/assets/fed7576b-03fd-4ee9-b3e6-1153ac98d646" />
</p>




## 2. Variables y tipos de datos

En R, todo lo que existe en tu sesión es un **objeto**: un número, una variable, un vector, una función, una base de datos, una gráfica. El panel **Environment** es la lista de los objetos que tienes vivos en este momento.

### Variables

Una variable es un espacio en memoria al que le damos un nombre para guardar un
valor que puede cambiar durante el programa.

**La forma estándar de asignar en R es `<-`.**

> ```r
> A <- 3
> B <- 125
> Y <- 8
> ```

Existen otras dos formas:
- = Funciona, pero se reserva para argumentos de funciones: mean(x, na.rm = TRUE).
- -> Existe, pero casi nadie la usa.

**Cuidado:** **= asigna, == compara.** 
> A = 3 guarda el 3 en A; A == 3 pregunta "¿A es igual a 3?". Si escribes if (A = 3), R te marca error.

**NOTA**: Todo lo que va después de `#` es para humanos, R lo ignora. Documentar el código lo hace entendible aún si lo revisas de nuevo tiempo después.

### Actividad (3 min)

> ```r
> # Asignación de variables
> A <- 3
> B <- 125 
> Y <- 8
> # Ver que se guardó en esas variables
> ```

<p align="center"> 
  <img width="1912" height="1132" alt="Captura de pantalla 2026-11-27 202251" src="https://github.com/user-attachments/assets/6b793bf2-79ee-48a2-8da9-a3fd5327c9b7" />
</p>

Si una operación no es asignada a una variable, la operación se realizará y su resultado sólo se desplegará en la pantalla, pero no quedará almacenada.

### Actividad (3 min)

> Corre el código.

> ```r
> # Ejemplo donde no se asigna una variable
> 3 + 5            # se muestra 8, pero no queda guardado
> # Ejemplo de asignación de variable
> var1 = 4 + 6     # ahora sí queda guardado
> var1
> ```

<p align="center"> 
  <img width="1916" height="1133" alt="Captura de pantalla 2026-11-27 203029" src="https://github.com/user-attachments/assets/2c3f2f15-fd2d-409b-b4d7-62f614318195" />
</p>

> **Pregunta:** Después de correr A + B, ¿Aparece una nueva variable en el Environment? ¿Por qué?

### Reglas para nombres de variables

Al momento de definir el nombre de una variable debemos tomar en consideración las siguientes reglas:

1. No deben comenzar con un número
2. No deben contener espacios en blanco
3. No deben contener símbolos especiales, excepto guión bajo ( _ ) o punto( . ).
4. **No uses nombres de funciones que ya existen en R.** Si llamas `data <- 5`, luego `data(cats)` va a fallar.

### Actividad (3 min)

> Algunos ejemplos de nombres válidos son:

> ```r
> Factor_de_cambio <- 2
> x1 <- 32.5
> gen_reprimido <- "catB"
> condicion <- "WT"; curso2020 <- "IntroR"; x <- 25
> ```

<p align="center"> 
  <img width="1915" height="1136" alt="image" src="https://github.com/user-attachments/assets/d4e7b512-710c-4ac6-bb14-e3d629898afb" />
</p>

**NOTAS:**
- Dejar un espacio a cada lado de `<-`. No es obligatorio, pero hace el código mucho más legible.
- Cada comando puede estar en una línea o varios comandos por línea separados por “;”.
- Si al escribir un comando damos enter y el comando queda incompleto, entonces, de manera automática R colocará un símbolo de más (+) indicando que el comando se encuentra incompleto y permitiendo completarlo. Mientras no se complete el comando, seguirá apareciendo el símbolo +, cada vez que demos enter.

<p align="center"> 
  <img width="1198" height="1132" alt="Captura de pantalla 2026-11-27 212425" src="https://github.com/user-attachments/assets/95eaaa32-da1f-487f-8c66-c98426316232" />
</p>

> **Pregunta:** ¿Puedes notar el detalle faltante? 

### R es sensible a mayúsculas y minúsculas en los nombres de objetos

Si bien es cierto que los nombres de variables pueden contener mayúsculas y minúsculas, es importante mencionar que, R **distingue entre mayúsculas y minúsculas**.

### Actividad (3 min) 

> **Pregunta:** ¿Puedes notar el error?

> ```r
> genoma <-"ecoli"
> Genoma <-"ecoli"
> GENOMA <-"Klebsiella"
> GeNoMa <-"Geobacter"
> ```

<p align="center"> 
  <img width="1342" height="1135" alt="Captura de pantalla 2026-11-27 213430" src="https://github.com/user-attachments/assets/f346c2f5-ea86-4320-906f-301b85a8a0e1" />
</p>

Son **cuatro variables distintas**. Por eso, si R te dice `object not found`, lo primero que debes revisar es si escribiste bien las mayúsculas.

<p align="center"> 
  <img width="1907" height="1132" alt="Captura de pantalla 2026-11-27 213643" src="https://github.com/user-attachments/assets/ede3e163-fbbf-4197-9fcd-62c7228c6f91" />
</p>

### Tipos de datos

En **R** (como en otros lenguajes de programación) hay diferentes tipos de datos; dentro de los más utilizados estan los **numéricos**, **lógicos** y **alfanuméricos** (o cadenas, *strings* en inglés).

### Actividad (3 min)

> Revisa lo siguiente

> ``` r
> Edad <- 18            # Valor numérico entero (int)
> LogFoldC <- 2.0075    # Valor numérico decimal (float)
> resultado <- TRUE     # Valor lógico, tiene dos estados (boolean)
> geneName = "CRP"      # Valor alfanumérico (character)
> ```

<p align="center"> 
  <img width="442" height="425" alt="image" src="https://github.com/user-attachments/assets/ac85097c-441c-40d1-b366-15ad213ed60d" />
</p>

<p align="center"> 
<img width="1161" height="1135" alt="Captura de pantalla 2026-11-27 215336" src="https://github.com/user-attachments/assets/33935064-d2fc-4f25-88dc-085cae7656c1" />
</p>

**NOTA**: Es importante resaltar que los valores de tipo caracter deben ser delimitados por comillas simples o dobles, de lo contrario R considera que es el nombre de un objeto.

Para saber de qué tipo es un objeto, usa `class()`:

### Actividad (3 min)
> Realiza la siguiente prueba

> ``` r 
> class(Edad)       # "numeric"
> class(resultado)  # "boolean"
> class(geneName)   # "character"
> ```

<p align="center">
  <img width="1220" height="1136" alt="Captura de pantalla 2026-11-27 215924" src="https://github.com/user-attachments/assets/8b42032b-55a8-4aad-aa0d-a7559b446489" />
</p>

## Valores perdidos

Los valores perdidos constituyen una clase particular de dato, que se codifica siempre como `NA` (Not Available), independientemente de que la variable sea numérica o alfanumérica. Estos valores sirven, por ejemplo, cuando se registran datos y no es posible obtener la información de algunas variables para determinados casos. Con carácter general, cualquier operación que involucre a un valor perdido dará como resultado también `NA`.

### Actividad (3 min)
> Realiza la siguiente prueba

> ``` r
> x <- c(1, 2, NA, 4)
>
> is.na(x)                 # TRUE FALSE TRUE FALSE
> mean(x)                  # NA
> mean(x, na.rm = TRUE)    # 2.333...
> ```

<p align="center">
  <img width="1092" height="1130" alt="image" src="https://github.com/user-attachments/assets/e86eebc1-5ce2-4ede-86e7-cb5d7ba3c672" />
</p>



## 3. Importar y exportar archivos

Hasta ahora escribimos los datos a mano. En realidad, los datos viven en archivos. Este bloque es el puente entre tu computadora y R.

> **Antes de empezar:** asegúrate de estar dentro de tu proyecto `curso_r`.
> Arriba de la consola debe decir `curso_r`. Si no, File > Open Project.

Vamos a dejar nuestra sesión en blanco, realiza lo siguiente:
1. Haz click dentro de la consola.
2. Menú **Session** > **Restart R**.
3. Mira el Environment: debe decir *Environment is empty*

### Rutas relativas vs rutas absolutas

**Ruta absoluta** — el camino completo desde la raíz del disco:

> C:/Users/Julieta/Downloads/curso_r/data/cats.csv


**Ruta relativa** — el camino desde donde estás parado (tu proyecto):

> data/cats.csv

**Regla de oro: usa siempre rutas relativas.**
- Si usas absolutas, tu script solo funciona en tu computadora. 
- Si usas relativas, funciona en la tuya y en la de tu compañero sin cambiar nada.

**NOTA:** en R, las rutas usan **barra normal** `/`, incluso en Windows. No uses `\` (barra invertida), porque R la lee como carácter de escape.

### Actividad (2 min)
> Haz el intento.

> ```r
> # Bien
> read.csv("data/cats.csv")
> #Mal (en Windows)
> read.csv("data\cats.csv")
> ```

<p align="center">
  <img width="1097" height="1137" alt="image" src="https://github.com/user-attachments/assets/abebdd73-bec7-47bc-bb8d-50bd28867a14" />
</p>

### ¿Cómo sé en dónde estoy?

> ```r
> getwd()      # ¿cuál es mi directorio de trabajo?
> list.files() # ¿qué archivos hay aquí?
> ```

### Importar y exportar archivos

**Importar:** Implica traer o incorporar un archivo externo hacia el programa o sistema en el que trabajas, generalmente a otro formato distinto al propio de la aplicación.

**Exportar:** Implica sacar o guardar datos desde tu programa hacia un archivo externo. Generalmente en formatos diferentes al nativo.

### Importar un CSV
Un archivo CSV (Comma Separated Values), es cualquier archivo de texto en el cual los caracteres están separados por comas, en el que los datos se organizan de manera tabular. Se compone de líneas de texto donde cada línea representa un registro (una fila) de la tabla y cada campo de datos se separa generalmente por comas. 

En formato de tabla vemos algo como esto:

<p align="center">
  <img width="867" height="367" alt="image" src="https://github.com/user-attachments/assets/46c291f7-eb8b-4d3c-80d0-bc33301eca0a" />
</p>

En formato SCV:

<p align="center">
  <img width="437" height="290" alt="image" src="https://github.com/user-attachments/assets/83a73473-d066-4f74-b7e1-c5487f4fba8a" />
</p>

La función base de R:

> cats <- read.csv("data/cats.csv")

¿Qué hace cada argumento?:

- `"data/cats.csv"`  #La ruta al archivo, entre comillas.
- `header = TRUE`    #La primera fila tiene los nombres de las columnas (es el valor por defecto).
- `sep = ","`        #El separador de columnas. Para CSV es coma; para TSV es "\t" (tabulador).

Versión completa:

> cats <- read.csv("data/cats.csv", header = TRUE, sep = ",")

### Importar un TSV

Un archivo TSV (Tab-Separated Values) es un formato de archivo de texto plano que representa valores delimitados por tabulaciones. La misma idea que un CSV, pero con pestañas en lugar de comas. 

<p align="center">
  <img width="505" height="277" alt="image" src="https://github.com/user-attachments/assets/4fbb2b51-e282-44c3-b865-fc0241c44682" />
</p>

La función base de R:

> datos <- read.delim("data/amrfinderplus.tsv")

¿Qué hace cada argumento?:

- `"read.delim()"`   #Lo mismo que `read.csv()`.
- `sep = "\t"`       #El separador de columnas. Para CSV es coma; para TSV es "\t" (tabulador).

### El problema de los acentos y comillas
Si tu archivo tiene acentos o eñes y sale con caracteres raros (`Ã±` en vez de `ñ`), el problema es la codificación. Prueba:

> datos <- read.csv("data/datos.csv", fileEncoding = "UTF-8")

<p align="center">
  <img width="642" height="325" alt="image" src="https://github.com/user-attachments/assets/06a3392e-9366-4a63-88df-6f7363c3f4ec" />
</p>

### Exportar un CSV

La función base de R:

> write.csv(cats, "data/cats_limpio.csv", row.names = FALSE)

¿Qué hace cada argumento?:

- `cats`                     #El objeto que quieres guardar.
- `"data/cats_limpio.csv"`   #Dónde guardarlo, **entre comillas**.
- `row.names = FALSE`        #**Siempre ponlo**. Si no, R agrega una columna extra con los números de fila.

### Exportar un TSV

La función base de R:

> write.table(cats, "data/cats_limpio.tsv",
>            sep = "\t", row.names = FALSE, quote = FALSE)

¿Qué hace cada argumento?:

- `sep = "\t"`       #Separa con tabuladores.
- `quote = FALSE`    #No pone comillas alrededor de cada valor.

  ### Actividad (8 min)

> 1. Confirma dónde estás con `getwd()` en la consola.
> 2. En el panel **Files** (abajo a la derecha), entra a la carpeta `data` con doble clic (verás la ruta en la barra de arriba del panel).
> 3. Descarga `cats.csv`y guárdalo en la carpeta `data/` de tu proyecto.
  > ```r
  > library(MASS)
  > data(cats)
  > write.csv(cats, "data/cats.csv", row.names = FALSE)
  > list.files("data")
  > ```   

<p align="center">
  <img width="1917" height="1136" alt="Captura de pantalla 2026-11-27 235947" src="https://github.com/user-attachments/assets/fd5167a7-574c-41f8-b271-7aaf28699d6a" />
</p>

> 4. Corre:
  > ``` r
  > getwd()
  > list.files("data")
  > cats <- read.csv("data/cats.csv")
  > head(cats)
  > str(cats)
  > ```      

> 5. Epórtalo:
  > ``` r 
  > write.csv(cats, "data/cats_copia.csv", row.names = FALSE)
  > ```   

> 6. Revisa la carpeta `data/` en el panel Files. Debe aparecer `cats_copia.csv`.

<p align="center">
  <img width="1915" height="1136" alt="Captura de pantalla 2026-11-28 000510" src="https://github.com/user-attachments/assets/d467b98e-b250-47a9-818a-50606fc8ad4c" />
</p>

>**Preguntas:** ¿cuántas filas y columnas tiene `cats`? ¿Qué diferencia hay entre `head()` y `str()`?

## 4. Guardar gráficos

Una gráfica que no guardaste no existe. Este bloque es corto pero se usa todas las veces que hagas un análisis.

### La forma recomendada: `ggsave()`
Este `ggsave()` guarda la **última gráfica que dibujaste**. No necesitas decirle cuál.

> ```r
> library(ggplot2)
> ggplot(cats, aes(x = Sex)) +
  > geom_bar(fill = "orange", color = "black") +
  > theme_classic()
> ggsave("plot/gatos.png", width = 4, height = 3)
> ```

¿Qué hace cada argumento?:
- `"plot/gatos.png"` #Dónde guardarla. La extensión decide el formato.
- `width = 4`, `height = 3` #Tamaño en pulgadas.
- `dpi = 300`        #Resolución. Para publicación usa 300; para pantalla, 72 basta.

Versión completa:

> ggsave("plot/gatos.png", width = 4, height = 3, dpi = 300)

**NOTA:** Recuerda que la carpeta `plot/` tiene que existir. `ggsave()` no la crea sola. Si te marca error, créala primero en el panel Files.

### Formatos: cuál usar

<p align="center">
  <img width="892" height="217" alt="image" src="https://github.com/user-attachments/assets/7dfa02c3-5c0d-4008-b31c-2a81f8c3c20a" />
</p>


ggsave("plot/gatos.pdf", width = 4, height = 3)   # para publicar
ggsave("plot/gatos.png", width = 4, height = 3, dpi = 300)  # para diapositiva

### Opcional: el botón export

En el panel **Plots** (abajo a la derecha) hay un botón **Export**.

- **Save as image**: Guarda como PNG, JPG, etc.
- **Save as PDF**: Guarda como PDF.
- **Copy to clipboard**: Copia la imagen para pegarla en Word o PowerPoint.

> **Ojo**: el botón solo funciona con gráficas que ya se dibujaron en el panel Plots. Si usaste `ggsave()`, la gráfica no aparece ahí necesariamente.

### Gráficas de R base
Si no usas ggplot2, la forma es distinta: abres un "dispositivo", dibujas y lo cierras.

> ``` r
> png("plot/gatos_base.png", width = 400, height = 300)
> barplot(table(cats$Sex), col = "orange")
> dev.off()
> ```

> `dev.off()` **es obligatorio**. Si lo olvidas, el archivo queda abierto y vacío.

> Actividad (5 min)
> Genera la gráfica de gatos con ggplot2.
> Guárdala como `plot/gatos.png` con `dpi = 300`.
> Guárdala también como `plot/gatos.pdf`.

  > ``` r
  > library(ggplot2)
  > data(cats, package = "MASS")  
  > # dir.create("plot")   # Sólo la primera vez, si ya existe avisa con un warning.
  > p <- ggplot(cats, aes(x = Sex)) + geom_bar(fill = "orange", color = "blue") +
  > theme_classic()
  > ggsave("plot/gatos.png", plot = p, width = 6, height = 4, dpi = 300)
  > ```

<p align="center">
<img width="1800" height="1200" alt="gatos" src="https://github.com/user-attachments/assets/d4afdd8b-836b-43cd-a9ea-27452121098e" />
</p>

> **Nota:** Intenta cambiar los colores de la gráfica y observa qué pasa.

## 5. Introducción a ggplot2

`ggplot2` es el paquete de gráficas más usado en R. Su lógica es distinta a la
de otros programas: no dibujas "una gráfica", construyes una **por capas**.

> **Lectura de apoyo:** capítulos 3 a 6 de
> [Data Visualization with R](https://rkabacoff.github.io/datavis/IntroGGPLOT.html)
> de Rob Kabacoff (gratuito y en línea). Para hoy basta el capítulo 3.

### La gramática de las gráficas

Toda gráfica en ggplot2 tiene tres piezas:

1. **Datos**: el dataframe que vas a graficar.
2. **Estética** (`aes`): qué columna va en qué eje, o qué columna controla el
   color, el tamaño o la forma.
3. **Geometría** (`geom_`): cómo se dibuja: barras, puntos, líneas, cajas.

> ```r
> ggplot(datos, aes(x = columna_x, y = columna_y)) +
>   geom_algo()
> ```

El `+` **agrega capas**. Y cada capa se escribe en su propia línea.

## Gráfica de barras

> ```r
> library(ggplot2)
> ggplot(cats, aes(x = Sex)) +
>  geom_bar(fill = "orange", color = "black") +
>  theme_classic()

Donde:
- `ggplot(cats, ...)`: toma el datafrase `cats`.
- `aes(x = Sex)`: pone la coluna `Sex` en el eje x.
- `geom_bar()`: dibuja barras que cuentan cuántos hay en cada categoría.
- `fill = "orange"`: relleno naranja.
- `color = "black"`: borde negro.
- `theme_classic()`: fondo blanco, sin cuadrícula.

**Nota:** `fill` es el **relleno** y `color` es el **borde**. Si pones `color = "orange"`, solo se pinta el borde.

<p align="center">
<img width="768" height="768" alt="image" src="https://github.com/user-attachments/assets/7957df1b-0c7f-47b2-a341-daa9496f62f0" />
</p>

### Histograma

Representación gráfica en forma de barras adyacentes que nos permite ver la distribución de una variable numérica agrupada en intervalos o clases.

> ``` r
> ggplot(cats, aes(x = Bwt)) +
>   geom_histogram(bins = 15, fill = "steelblue", color = "white") +
>   theme_classic()
> ```

`bins = 15` controla cuántas barras hay.

<p align="center">
<img width="768" height="768" alt="image" src="https://github.com/user-attachments/assets/e78c372f-2db1-410f-8837-cae41dfcfc3d" />
</p>

### Diagrama de dispersión

Representación gráfica que usa coordenadas para mostrar la relación entre dos variables numéricas mediante puntos.

> ``` r
> ggplot(cats, aes(x = Bwt, y = Hwt)) +
>   geom_point(color = "darkred", size = 2) +
>   theme_classic()
> ```

<p align="center">
<img width="474" height="378" alt="image" src="https://github.com/user-attachments/assets/bfc73d15-6796-4cd7-920f-2442e30e02af" />
</p>

### BoxPlot

También conocido como diagrama de caja y bigotes, es una representación gráfica que permite comparar una variable numérica entre categorías.

> ``` r
> ggplot(cats, aes(x = Sex, y = Bwt)) +
>   geom_boxplot(fill = "lightgreen") +
>   theme_classic()
> ```

<p align="center">
<img width="960" height="960" alt="image" src="https://github.com/user-attachments/assets/9ba955cf-b392-4728-a19f-53ec0f46c628" />
</p>

### Títulos y etiquetas

Permiten identificar qué datos se están mostrando, qué miden los ejes y cuál es el valor de cada punto o cada barra.

> ``` r
>ggplot(cats, aes(x = Bwt, y = Hwt)) +
>   geom_point(color = "darkred") +
>   labs(
>     title = "Peso corporal y peso del corazón",
>     subtitle = "144 gatos domésticos",
>     x = "Peso corporal (kg)",
>     y = "Peso del corazón (g)"
>   ) +
>   theme_classic()
> ```

### Separar por categoría con `color`

> ``` r
> ggplot(cats, aes(x = Bwt, y = Hwt, color = Sex)) +
>   geom_point(size = 2) +
>   theme_classic()
> ```

`color = Sex` dentro de `aes()` le dice a ggplot2 que use la columna `Sex` para colorear. 
**Fuera de `aes()`**: R recibe un valor literal y todos los puntos lo llevan.
**Dentro de `aes()`**: R recibe una columna. Agrupa las filas por sus valores y asigna un color a cada grupo. 

> geom_point(color = "red")     # todos rojos (tú lo decides)
> geom_point(aes(color = Sex))  # un color por sexo (lo decide la columna)

Para elegir tú los colores manualmente: `scale_color_manual()`

> ``` r
> ggplot(cats, aes(x = Bwt, y = Hwt, color = Sex)) +
>   geom_point(size = 2) +
>   scale_color_manual(values = c(F = "orange", M = "blue")) +
>   theme_classic()
> ```

> **Actividad (10 min): Cuatro gráficas**
> Con el dataframe cats, genera y guarda estas cuatro gráficas en plot/:
> Todas con título y ejes etiquetados. Guárdalas con `ggsave()`.
> 1. Barras: cuántos gatos hay de cada sexo.

> ``` r
>   p1 <- ggplot(cats, aes(x = Sex, fill = Sex)) +
>    geom_bar() +
>    labs(title = "Número de gatos por sexo",
>         x = "Sexo", y = "Número de gatos") +
>     theme_classic()
>   ggsave("plot/01_barras_sexo.png", plot = p1, width = 6, height = 4, dpi = 300)
>  ```

<p align="center">
<img width="1800" height="1200" alt="01_barras_sexo" src="https://github.com/user-attachments/assets/c9b4c441-6218-43d0-8b7d-b4239af1f275" />
</p>

> 2. Histograma: distribución del peso corporal (Bwt).

> ``` r
> pp2 <- ggplot(cats, aes(x = Bwt)) +
>    geom_histogram(bins = 15, fill = "pink", color = "magenta") +
>    labs(title = "Distribución del peso corporal de los gatos",
>         x = "Peso corporal (kg)", y = "Frecuencia") +
>    theme_classic()
> ggsave("plot/02_histograma_bwt.png", plot = p2, width = 6, height = 4, dpi = 300)
> ```

<p align="center">
<img width="1800" height="1200" alt="02_histograma_bwt" src="https://github.com/user-attachments/assets/ea8b38e8-ae32-4285-a69b-b0dad801457b" />
</p>

> 3. Dispersión: Bwt vs Hwt.

> ``` r
> p3 <- ggplot(cats, aes(x = Bwt, y = Hwt, color = Sex)) +
>  geom_point(size = 2) +
>  labs(title = "Peso corporal vs peso del corazón",
>       x = "Peso corporal (kg)",
>       y = "Peso del corazón (g)") +
>  theme_classic()
> ggsave("plot/03_dispersion_bwt_hwt.png", plot = p3, width = 6, height = 4, dpi = 300)
> ```

<p align="center">
<img width="1800" height="1200" alt="03_dispersion_bwt_hwt" src="https://github.com/user-attachments/assets/01b619b1-6d36-4b8e-9a8b-56f90c4b1680" />
</p>

> 4. Boxplot: Bwt vs Sex.

> ``` r
> p4 <- ggplot(cats, aes(x = Sex, y = Bwt, fill = Sex)) +
>  geom_boxplot() +
>  labs(title = "Peso corporal por sexo",
>       x = "Sexo",
>       y = "Peso corporal (kg)") +
>  theme_classic()
> ggsave("plot/04_boxplot_bwt_sex.png", plot = p4, width = 6, height = 4, dpi = 300)
> ```

<p align="center">
<img width="1800" height="1200" alt="04_boxplot_bwt_sex" src="https://github.com/user-attachments/assets/794675dc-a91a-4020-9d04-dcd4fec0f404" />
</p>

**Pregunta final:** ¿cuál de las cuatro te dice más sobre los datos? ¿Por qué?

### Análisis estadístico básico

Ya sabemos describir datos y graficarlos. Ahora vamos a **responder preguntas**
con esos datos: ¿los machos pesan más? ¿el peso corporal predice el peso del
corazón? Este bloque usa el mismo `cats` de antes, así que no hay que importar
nada nuevo.

Todo análisis básico sigue el mismo camino:

1. **Describir**: ¿cómo son mis datos? (media, desviación, rangos)
2. **Comparar**: ¿dos grupos difieren? (prueba t)
3. **Relacionar**: ¿dos variables van juntas? (correlación)
4. **Modelar**: ¿puedo predecir una a partir de la otra? (regresión)

### Estadística descriptiva

> ``` r
> mean(cats$Bwt)    # media del peso corporal
> sd(cats$Bwt)      # desviación estándar
> median(cats$Bwt)  # mediana
> range(cats$Bwt)   # mínimo y máximo
> ```

¿Qué significa cada una?
- Media: el promedio. 
- Mediana: el valor de en medio. Resiste los extremos.
- Desviación estándar: qué tan dispersos están los valores alrededor de la media. Chica = datos apretados; grande = datos regados.

> Actividad: 
> 1. ¿Cuál es el gato más pesado?
> 2. ¿La media y la mediana de `Bwt` son parecidas? ¿Qué te dice eso?
> 3. ¿Hay más machos o más hembras en el dataset?
> **NOTA:** Revisar gráfica de barras.

### Prueba T de Student

La prueba t de Student compara las medias de dos grupos.
¿El peso corporal `(Bwt)` difiere entre machos y hembras?

> t.test(Bwt ~ Sex, data = cats)

¿Qué hace cada parte?:
- `Bwt ~ Sex`: se lee "Bwt según Sex". La variable antes de la ~ es la que se mide; la de después es la que define los grupos.
- `data = cats`: de dónde salen las columnas. Así no hay que escribir `cats$Bwt` y `cats$Sex` por separado.

> **NOTA:** Cómo interpretar el p-value: si p-value es menor a 0.05, se considera que la diferencia es estadísticamente significativa. Si es mayor, no hay evidencia suficiente para decir que los grupos difieren. No significa que sean iguales: significa que no lo podemos demostrar con estos datos.

> Actividad
> 1. ¿Qué grupo pesa más?
> 2. ¿El p-valor es menor a 0.05?
> 3. ¿La gráfica (boxplot) y la prueba dicen lo mismo? ¿Qué te dice la caja más alta?

### Correlación

La correlación mide el grado de relación entre dos variables numéricas, indicando cómo varía una variable cuando cambia la otra.
¿Los gatos más pesados tienen el corazón más pesado?

> cor(cats$Bwt, cats$Hwt)

cor() devuelve un número entre -1 y 1:
- Cerca de 1: cuando una sube, la otra sube (correlación positiva fuerte).
- Cerca de 0: no hay relación lineal.
- Cerca de -1: cuando una sube, la otra baja (correlación negativa fuerte).

Para saber si esa correlación es significativa:

> cor.test(cats$Bwt, cats$Hwt)

> **NOTA:** Revisar gráfica de dispersión.

### Regresión lineal

La regresión lineal es un modelo que describe cómo cambia una variable cuando cambia otra, ajustando la recta que mejor pasa por los puntos.

> modelo <- lm(Hwt ~ Bwt, data = cats)
> summary(modelo)

¿Qué hace cada parte?
- `lm()` — linear model, modelo lineal.
- `Hwt ~ Bwt`: se lee "Hwt en función de Bwt". `Hwt` es lo que quieres predecir (variable dependiente); `Bwt` es lo que usas para predecir (variable independiente).
- `modelo <-: guarda el modelo en un objeto.

Para obtener directamente los 3 datos que queremos analizar.

> ```{r}
> coef(modelo)                  # intercepto y pendiente
> summary(modelo)$r.squared     # R cuadrado
> ```

La recta se describe con dos números(`coef(modelo))`:

- **Pendiente** (el coeficiente de `Bwt`): cuánto sube `Hwt` por cada unidad de
  `Bwt`.
- **Intercepto**: el valor de `Hwt` cuando `Bwt` es 0. Es el arranque de la
  recta, aunque un gato de 0 kg no exista.

Significado de R²
Indica qué porcentaje de la variación de una variable dependiente es explicada por las variables independientes del modelo. 

> Si `Multiple R-squared` es 0.65, el peso corporal explica el **65%** de las
diferencias en el peso del corazón. El otro 35% depende de otras cosas: raza,
edad, alimentación, o simple variación individual.

> Actividad:
> 1. ¿Cuál es el R²? ¿Qué porcentaje de la variación explica?
> 2. ¿La recta azul pasa por en medio de la nube de puntos?


# Información adicional

[Introducción a estadística con R](https://bookdown.org/matiasandina/R-intro/)

[R for Data Science](https://r4ds.had.co.nz/index.html)

[Practical Statistics in Medicine with R](https://practical-stats-med-r.netlify.app/)

[R y python - estadística](https://www.datanovia.com/learn/)




