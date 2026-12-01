# Introducción a Linux

**Duración:** 3 horas · **Nivel:** básico, sin experiencia previa en línea de comandos

**Al terminar la sesión podrás:**

* Conectarte a un servidor remoto por SSH.
* Moverte por el sistema de archivos y crear, copiar, mover, renombrar y borrar archivos.
* Usar comodines (`*`, `?`, `[ ]`) para trabajar con muchos archivos a la vez.
* Buscar archivos (`find`) y texto dentro de archivos (`grep`).
* Escribir y ejecutar un script de bash con un ciclo `for`.

### Agenda sugerida

| Tiempo | Tema |
|---|---|
| 0:00 – 0:20 | 1. Conceptos básicos: Linux, kernel, shell, sistema de archivos |
| 0:20 – 0:30 | 2. Conexión al servidor |
| 0:30 – 1:15 | 3. Navegación y manejo de archivos (Ejercicios 1 y 2) |
| 1:15 – 1:25 | Descanso |
| 1:25 – 1:55 | 4. Ver contenido, buscar y encadenar comandos (Ejercicio 3) |
| 1:55 – 2:15 | 5. Variables, permisos y editores de texto |
| 2:15 – 2:35 | 6. Scripts de bash y ciclo `for` (Ejercicio 4) |
| 2:35 – 3:00 | 7. Ejercicio integrador |

---

## 1. Conceptos básicos

### ¿Qué es Linux?

Un **sistema operativo (SO)** es el conjunto de programas que controla el hardware de una computadora y permite que funcionen los demás programas (Windows, macOS y Linux son sistemas operativos).

Estrictamente, **Linux es el kernel** (el núcleo del sistema), creado en 1991 por [Linus Torvalds](https://www.cisinformatica.cat/es/quien-es-linus-torvalds-el-padre-de-linux/) y desarrollado hoy por miles de programadores de todo el mundo. Cuando el kernel se empaqueta junto con herramientas, programas y un entorno gráfico, se obtiene una **distribución** (Ubuntu, Fedora, Rocky Linux, etc.).

Linux es **software libre**: se distribuye gratis y con su **código fuente**, de modo que cualquiera puede estudiarlo y modificarlo.

### ¿Por qué Linux en bioinformática?

* La mayoría de los programas de bioinformática (QIIME 2, BWA, samtools, GATK, etc.) están hechos para Linux y muchos solo funcionan ahí.
* Los servidores y clústeres de cómputo donde se analizan datos genómicos usan Linux.
* Es **multiusuario y multitarea**: varias personas pueden trabajar en el mismo servidor al mismo tiempo.
* La línea de comandos permite **automatizar**: una tarea que en una interfaz gráfica requiere cientos de clics se resuelve con una línea o un script reproducible.

### Kernel y shell

El **kernel** es el programa que controla el hardware: decide qué programa usa la CPU, cuánta memoria recibe y quién accede al disco duro.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Kernel.png?raw=true" alt="kernel" width="500">
</p>

Nosotros no hablamos directamente con el kernel. Usamos un intermediario: el **shell**. El shell lee los comandos que escribimos, se los pasa al kernel y nos muestra el resultado. Además, podemos guardar comandos en un archivo de texto (un **script**) para ejecutarlos todos de una vez.

Existen varios shells (`sh`, `csh`, `ksh`, `zsh`...). En este curso usaremos **bash**, el más común en Linux.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/shell.png?raw=true" alt="shell" width="1000">
</p>

**Atajos de bash que te ahorrarán mucho tiempo:**

| Tecla | Qué hace |
|---|---|
| `↑` / `↓` | Recorren el historial de comandos ya escritos |
| `TAB` | Autocompleta nombres de archivos, carpetas y comandos (¡úsalo siempre! evita errores de dedo) |
| `Ctrl + C` | Cancela el comando que se está ejecutando |
| `clear` o `Ctrl + L` | Limpia la pantalla |

### El sistema de archivos

Linux organiza los archivos y directorios (carpetas) en forma de **árbol invertido**. La raíz de todo el árbol es el directorio **`/`**. Cada usuario tiene su directorio personal (**home**), por ejemplo `/home/lab13`.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/EstructuraLinux.png?raw=true" alt="estructura" width="1000">
</p>

> **Importante:** Linux distingue mayúsculas de minúsculas. `Datos`, `datos` y `DATOS` son tres nombres diferentes.

### ¿Cómo uso Linux si mi computadora tiene Windows?

1. **[MobaXterm](https://mobaxterm.mobatek.net/download.html)** (lo usaremos en clase): terminal para Windows con cliente SSH para conectarse a servidores remotos.
2. **Terminal de Windows / PowerShell**: Windows 10 y 11 ya incluyen el comando `ssh`.
3. **Terminal de RStudio**: menú *Tools → Terminal*.
4. **WSL (Windows Subsystem for Linux)**: instala Ubuntu dentro de Windows sin borrar nada.
5. **Instalar Linux** en una partición o en otra computadora: [Ubuntu](https://ubuntu.com/download/desktop) (versión LTS), [Fedora](https://fedoraproject.org/), entre otras.

> En macOS no necesitas instalar nada: la aplicación **Terminal** ya funciona igual que en Linux.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/MobaxTermn.png?raw=true" alt="mobaxterm" width="800">
</p>

---

## 2. Conexión al servidor

Trabajaremos en el servidor del lab13 de la UBIMED de la FES Iztacala (8 núcleos, 16 GB de RAM), que ya tiene instalados los programas del curso.

$${\color{red}NOTA \space IMPORTANTE: \space no \space acceder \space después \space del \space curso}$$

### Terminal local y terminal remota

* **Sesión local:** los comandos se ejecutan en *tu* computadora.
* **Sesión remota:** los comandos se ejecutan en *otra* computadora (el servidor), aunque los escribas en tu teclado.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/LocalRemota.jpg?raw=true" alt="local vs remota" width="1000">
</p>

**SSH** (*Secure Shell*) es el protocolo que permite conectarse de forma segura a otra computadora a través de la red para ejecutar comandos y transferir archivos.

La sintaxis general es `ssh usuario@dirección_del_servidor`. En nuestro caso:

```bash
ssh lab13@132.248.216.138
```

Te pedirá la contraseña que se indique en el taller. **Al escribirla no aparece nada en pantalla (ni asteriscos); es normal.** Escríbela y presiona Enter.

**En MobaXterm:** *Session → SSH*, escribe la IP en *Remote host*, activa *Specify username* y escribe el usuario.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/blob/main/Unidad1/Figuras/MobaXterm_Conexion.png?raw=true" alt="conexion MobaXterm">
</p>

Una vez conectado, todo lo que escribas en la terminal (área negra) se ejecuta en el servidor. El panel de la izquierda permite ver los archivos, pero en el curso trabajaremos desde la línea de comandos. Si abres una pestaña nueva sin hacer `ssh`, será una sesión local.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/blob/main/Unidad1/Figuras/MobaXterm_2.png?raw=true" alt="MobaXterm sesion">
</p>

---

## 3. Navegación y manejo de archivos

### Estructura de un comando

```
comando  [-opciones]  [argumentos]
```

Ejemplo: en `ls -lh Documents`, `ls` es el comando, `-lh` son las opciones y `Documents` es el argumento (sobre qué actúa).

Para ver la ayuda de casi cualquier comando: `comando --help` o `man comando` (sal de `man` con la tecla `q`).

**Material de consulta:**
[lista de comandos útiles (PDF)](https://github.com/Martinez-Gregorio-Hector/Curso_UJAT/blob/main/MaterialDeApoyo/linux-commands-cheatsheet.pdf) ·
[intro2linux](https://vinuesa.github.io/intro2linux/index.html) ·
[GeeksforGeeks: cheat sheet](https://www.geeksforgeeks.org/linux-unix/linux-commands-cheat-sheet/) ·
[Tutorial de Unix (caps. 1-5)](http://www.ee.surrey.ac.uk/Teaching/Unix/)

### `pwd`: ¿dónde estoy?

`pwd` (*print working directory*) muestra el directorio en el que te encuentras.

```bash
pwd
## /home/lab13
```

### `ls`: ¿qué hay aquí?

`ls` lista los archivos y directorios del directorio actual, en orden alfabético.

```bash
ls
## anaconda3  Desktop  Documents  Downloads  miniconda3  Music  Pictures ...
```

Opciones más usadas:

| Opción | Qué hace |
|---|---|
| `-l` | Formato largo: permisos, dueño, tamaño y fecha de modificación |
| `-h` | Tamaños legibles para humanos (K, M, G). Se usa junto con `-l` |
| `-a` | Muestra también los archivos ocultos (los que empiezan con `.`) |
| `-t` | Ordena por fecha de modificación (los más recientes primero) |
| `-S` | Ordena por tamaño |
| `-r` | Invierte el orden |

Las opciones se pueden combinar: `ls -lh`, `ls -lhS`, `ls -lat`.

```bash
ls -lh
## drwxr-xr-x. 38 lab13 lab13 4.0K Oct 21 19:45 anaconda3
## drwxr-xr-x.  8 lab13 lab13  104 Nov  4 14:58 Documents
## drwxr-xr-x.  3 lab13 lab13  132 Oct 21 19:36 Downloads
## ...
```

La `d` al inicio indica que es un directorio; un `-` indica un archivo. El resto de la línea lo explicamos en la sección de permisos.

### `cd`: moverse entre directorios

`cd destino` (*change directory*) te lleva al directorio indicado.

| Comando | A dónde te lleva |
|---|---|
| `cd` (sin nada) o `cd ~` | A tu directorio personal (home) |
| `cd ..` | Un nivel arriba (al directorio "padre") |
| `cd -` | Al directorio en el que estabas antes |
| `cd Documents` | Al directorio `Documents` que está *dentro* del actual |

**Rutas absolutas y relativas.** El destino se puede escribir de dos formas:

* **Ruta absoluta:** empieza con `/` y describe el camino completo desde la raíz. Funciona sin importar dónde estés.
* **Ruta relativa:** no empieza con `/` y describe el camino *desde donde estás ahora*. `..` significa "el directorio de arriba" y `.` significa "el directorio actual".

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/MetodosDeInvestigacionLabII_EcologiaFESIztacalaUNAM_2026/blob/main/PresentacionesEnClase_Bioinformatica/Figuras/Rutas.jpg?raw=true" alt="rutas" width="600">
</p>

Si estoy en `dir_001` y quiero ir a `dir_002`:

```bash
# Ruta absoluta
cd /home/filogenomica/dir_002

# Ruta relativa: subo un nivel (..) y entro a dir_002
cd ../dir_002
```

Vamos a trabajar en `/home/lab13/Documents/Curso_UJED`:

```bash
cd /home/lab13/Documents/Curso_UJED
pwd
## /home/lab13/Documents/Curso_UJED
```

### `mkdir`: crear directorios

Cada estudiante creará un directorio con su nombre dentro de `Curso_UJED`.

**Reglas para nombrar archivos y directorios:**

* **No uses espacios.** Usa guion bajo o guion: `hector_martinez` o `HectorMartinez`.
* Usa solo letras sin acentos, números, `.`, `_` y `-`. Evita `ñ`, acentos y símbolos como `%`, `$`, `&`.
* Nombres cortos y descriptivos; extensiones consistentes (por ejemplo, siempre `.jpg`, no a veces `.jpeg`).

¿Por qué no usar espacios? Mira lo que pasa:

```bash
mkdir Hector Martinez     # el espacio separa argumentos: ¡crea DOS directorios!
mkdir HectorMartinez      # correcto: crea uno solo

ls -lh
## drwxr-xr-x. 2 lab13 lab13 6 Nov  5 16:15 Hector
## drwxr-xr-x. 2 lab13 lab13 6 Nov  5 16:08 HectorMartinez
## drwxr-xr-x. 2 lab13 lab13 6 Nov  5 16:15 Martinez
```

Para crear varios niveles de directorios de una vez: `mkdir -p proyecto/datos/crudos`.

### `rmdir`: borrar directorios vacíos

```bash
rmdir Hector Martinez
ls
## HectorMartinez
```

`rmdir` **solo borra directorios vacíos**. Para borrar un directorio con contenido se usa `rm -r` (ver abajo).

### `mv`: mover y renombrar

`mv origen destino` sirve para dos cosas:

* **Renombrar**, si el destino es un nombre nuevo: `mv HectorMartinez MAGH`
* **Mover**, si el destino es un directorio que ya existe: `mv archivo.txt MAGH/`

```bash
mv HectorMartinez MAGH
ls
## MAGH
```

> ⚠️ Si el destino ya existe como archivo, `mv` lo **sobrescribe sin preguntar**. Usa `mv -i` para que pida confirmación.

**Entra ahora a tu directorio** (`cd MAGH`, con tu nombre). Todos los ejercicios siguientes se hacen ahí.

### `touch`: crear archivos vacíos

```bash
touch notas.txt
```

**Crear muchos archivos a la vez con llaves `{ }`.** Bash "expande" las llaves antes de ejecutar el comando:

```bash
touch my_scr{a,e,i,o,u}pt
# bash lo convierte en: touch my_scrapt my_scrept my_script my_scropt my_scrupt

ls
## my_scrapt  my_scrept  my_script  my_scropt  my_scrupt
```

También funcionan con rangos: `{1..5}` produce `1 2 3 4 5` y `{01..10}` produce `01 02 ... 10`.

### `cp`: copiar

```bash
cp my_scrapt my_scrapt_v2      # copia un archivo
cp -r Scripts/ Scripts_copia   # copia un directorio completo (-r = recursivo)
```

### `rm`: borrar

```bash
rm my_scrapt_v2        # borra un archivo
rm -r directorio/      # borra un directorio y todo su contenido
```

> ⚠️ **En la terminal no hay papelera de reciclaje.** Lo que borras con `rm` no se puede recuperar. Antes de usar `rm` con comodines (como `rm *.txt`), ejecuta primero `ls *.txt` para ver exactamente qué se va a borrar.

### Comodines (*wildcards*)

Los comodines permiten referirse a **muchos archivos con un solo patrón**. Es el shell (no `ls`) quien los interpreta, por lo que funcionan con **cualquier comando**: `ls`, `cp`, `mv`, `rm`, `cat`...

| Comodín | Significado | Ejemplo | Coincide con |
|---|---|---|---|
| `*` | Cualquier cantidad de caracteres (incluso ninguno) | `my*` | todo lo que empieza con `my` |
| `?` | Exactamente un carácter | `my_scr?pt` | `my_scrapt`, `my_script`... |
| `[ai]` | Un carácter de la lista | `my_scr[ai]pt` | `my_scrapt`, `my_script` |
| `[a-i]` | Un carácter del rango | `my_scr[a-i]pt` | `my_scrapt`, `my_scrept`, `my_script` |
| `[!i]` | Cualquier carácter **excepto** los indicados | `my_scr[!i]pt` | todos menos `my_script` |

```bash
ls my_scr?pt
ls my_s*t
ls my_scr[ai]pt
ls my_scr[a-i]pt
ls my_scr[!i]pt
```

---

### 📝 Ejercicio 1. Navegación (10 min)

1. Ve a tu directorio personal con `cd` y comprueba dónde estás con `pwd`.
2. Regresa a tu directorio de trabajo usando una **ruta absoluta**.
3. Sube un nivel con `cd ..` y lista el contenido con `ls`. ¿Ves los directorios de tus compañeros?
4. Regresa a tu directorio con una **ruta relativa**.
5. Crea, con un solo comando, la estructura `practica/datos` y `practica/resultados` (pista: `mkdir -p` y llaves `{ }`).

---

### 📝 Ejercicio 2. Manejo de muchos archivos: la ventaja de la terminal (20 min)

Imagina que el secuenciador te entregó 60 archivos: 30 muestras, cada una con lectura R1 y R2. Hacer esto con el ratón llevaría mucho tiempo; con la terminal, segundos.

```bash
cd practica/datos

# 1. Crea los 60 archivos con UN solo comando
touch mustra_{01..30}_R{1,2}.fastq

# 2. Cuenta cuántos archivos hay (el | se explica más adelante)
ls | wc -l
```

Ahora responde usando comodines:

1. Lista solo los archivos de la lectura **R1**.
2. Lista solo las muestras **01 a 09** (pista: `mustra_0?_*`).
3. Lista solo las muestras **10 a 19**.
4. Lista las muestras **01, 05 y 10** de ambas lecturas (pista: llaves `{ }`).
5. Crea dos directorios, `R1` y `R2`, y **mueve** todos los archivos R1 a `R1/` y los R2 a `R2/` usando un comando `mv` para cada uno.
6. Comprueba con `ls R1 | wc -l` que hay 30 archivos en cada directorio.

> ¿Te diste cuenta de que todos los archivos dicen **mustra** en lugar de **muestra**? En la sección 6 aprenderemos a corregir los 60 nombres de una sola vez.

<details>
<summary>Ver soluciones</summary>

```bash
ls *_R1.fastq
ls mustra_0?_*
ls mustra_1?_*
ls mustra_{01,05,10}_*
mkdir R1 R2
mv *_R1.fastq R1/
mv *_R2.fastq R2/
ls R1 | wc -l
ls R2 | wc -l
```
</details>

---

## 4. Ver contenido, buscar y encadenar comandos

Regresa a tu directorio (`cd ~/Documents/Curso_UJED/TU_NOMBRE`) y descarga el archivo de práctica con `wget`. Contiene información de 227,496 vuelos que salieron de Houston en 2011.

```bash
wget https://raw.githubusercontent.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/refs/heads/main/Unidad1/Datos/flights.csv
```

### Ver el contenido de un archivo

| Comando | Para qué sirve |
|---|---|
| `cat archivo` | Imprime **todo** el archivo. Útil solo para archivos pequeños |
| `head -n 5 archivo` | Muestra las primeras 5 líneas |
| `tail -n 5 archivo` | Muestra las últimas 5 líneas |
| `less archivo` | Abre el archivo para recorrerlo con las flechas; `/palabra` busca; `q` sale |
| `wc -l archivo` | Cuenta las líneas |

```bash
head -n 3 flights.csv
## "date","hour","minute","dep","arr","dep_delay","arr_delay","carrier","flight","dest","plane","cancelled","time","dist"
## 2011-01-01 12:00:00,14,0,1400,1500,0,-10,"AA",428,"DFW","N576AA",0,40,224
## 2011-01-02 12:00:00,14,1,1401,1501,1,-9,"AA",428,"DFW","N557AA",0,45,224
```

> Si ejecutas `cat flights.csv`, la terminal imprimirá 227 mil líneas. Si te pasa, presiona `Ctrl + C`.

`wc` sin opciones muestra líneas, palabras y bytes:

```bash
wc flights.csv
## 227497   454993 17148271 flights.csv

wc -l flights.csv
## 227497 flights.csv
```

(Son 227,497 líneas: 227,496 vuelos + 1 línea de encabezado).

### `grep`: buscar texto dentro de archivos

`grep "patrón" archivo` muestra las líneas que contienen el patrón.

| Opción | Qué hace |
|---|---|
| `-c` | Cuenta las líneas que coinciden en lugar de mostrarlas |
| `-v` | Muestra las líneas que **no** coinciden |
| `-i` | Ignora mayúsculas y minúsculas |
| `-l` | Muestra solo los **nombres de archivo** que contienen el patrón |

```bash
grep "N576AA" flights.csv | head      # vuelos de un avión en particular
grep -c '"DFW"' flights.csv           # ¿cuántos vuelos fueron a Dallas (DFW)?
## 6653
```

### `find`: buscar archivos por nombre

`find dónde -name "patrón"` busca archivos en un directorio **y en todos sus subdirectorios**.

```bash
find . -name "*.csv"          # todos los .csv a partir de aquí (.)
find . -name "*_R2.fastq"     # todos los archivos R2, estén donde estén
```

> Pon el patrón entre comillas para que el comodín lo interprete `find` y no el shell.

### Tuberías (`|`): encadenar comandos

El símbolo `|` (*pipe*) envía la salida de un comando como entrada del siguiente. Así se combinan comandos sencillos para resolver tareas complejas.

```bash
ls | wc -l                          # ¿cuántos archivos hay aquí?
grep '"AA"' flights.csv | wc -l     # ¿cuántos vuelos de American Airlines?
grep '"DFW"' flights.csv | head -n 3
```

Un ejemplo más largo, construido paso a paso: **¿cuáles son los 5 destinos más frecuentes?**

```bash
cut -d, -f10 flights.csv | sort | uniq -c | sort -nr | head -n 5
##   9820 "DAL"
##   7886 "ATL"
##   6823 "MSY"
##   6653 "DFW"
##   6064 "LAX"
```

| Paso | Qué hace |
|---|---|
| `cut -d, -f10` | Extrae la columna 10 (`dest`), usando la coma como separador |
| `sort` | Ordena alfabéticamente (deja juntos los iguales) |
| `uniq -c` | Cuenta cuántas veces se repite cada valor |
| `sort -nr` | Ordena numéricamente (`-n`) de mayor a menor (`-r`) |
| `head -n 5` | Muestra los primeros 5 |

> Ejecuta la línea agregando un comando a la vez para ver qué aporta cada paso.

### Redirección: guardar la salida en un archivo

| Símbolo | Qué hace |
|---|---|
| `comando > archivo` | Guarda la salida en un archivo. **Si el archivo existe, lo sobrescribe** |
| `comando >> archivo` | Agrega la salida al **final** del archivo, sin borrar lo que ya tenía |

```bash
grep '"DFW"' flights.csv > vuelos_DFW.csv
wc -l vuelos_DFW.csv
## 6653 vuelos_DFW.csv

date > registro.txt
who >> registro.txt
cat registro.txt
```

---

### 📝 Ejercicio 3. Buscar y contar (20 min)

Usa `flights.csv`. La columna 8 es la aerolínea (`carrier`), la 10 el destino (`dest`) y la 12 indica si el vuelo se canceló (`1`) o no (`0`).

1. ¿Cuántos vuelos fueron a Atlanta (`"ATL"`)?
2. Guarda los vuelos a Atlanta en un archivo `vuelos_ATL.csv` y comprueba con `wc -l` que tiene el número correcto de líneas.
3. Muestra las últimas 3 líneas de `vuelos_ATL.csv`.
4. ¿Cuántos vuelos tiene cada aerolínea? (pista: adapta el ejemplo de los 5 destinos usando la columna 8).
5. ¿Cuántos vuelos se cancelaron? (pista: `cut -d, -f12` y `sort | uniq -c`).
6. Desde tu directorio, usa `find` para listar todos los archivos `.fastq` que creaste en el Ejercicio 2. ¿Cuántos son? (pista: `| wc -l`).

<details>
<summary>Ver soluciones</summary>

```bash
grep -c '"ATL"' flights.csv                         # 7886
grep '"ATL"' flights.csv > vuelos_ATL.csv
wc -l vuelos_ATL.csv
tail -n 3 vuelos_ATL.csv
cut -d, -f8 flights.csv | sort | uniq -c | sort -nr
cut -d, -f12 flights.csv | sort | uniq -c           # 2973 cancelados (1)
find . -name "*.fastq" | wc -l                      # 60
```
</details>

---

## 5. Variables, permisos y editores de texto

### Variables

Una **variable** es un nombre que guarda un valor. Se crea con `nombre=valor` y se usa anteponiendo `$`.

```bash
mi_variable=Hola
echo $mi_variable
## Hola
```

**Reglas (fuente de errores muy comunes):**

* **Sin espacios** alrededor del `=`. `var = 10` produce un error; `var=10` es correcto.
* Distingue mayúsculas: `Var1` y `var1` son variables diferentes.
* Si el valor tiene espacios, usa comillas: `nombre="Maria Lopez"`.

El sistema ya tiene definidas algunas **variables de entorno** (con nombres en mayúsculas). Puedes verlas todas con `env`:

```bash
echo $USER       # tu usuario
echo $HOME       # tu directorio personal
echo $HOSTNAME   # nombre de la computadora
```

**¿Para qué sirven las variables en bioinformática?** Para no repetir rutas largas y poder cambiarlas en un solo lugar:

```bash
# Sin variable: la ruta larga se escribe completa cada vez que se usa
qiime feature-classifier classify-sklearn \
  --i-classifier /home/lab13/Reference/Referencia_silva_138/silva-138-99-nb-classifier.qza \
  --i-reads qiime2/qza/seqs-dada2.qza \
  --o-classification qiime2/qza/taxonomy.qza

# Con variable
silva138=/home/lab13/Reference/Referencia_silva_138/silva-138-99-nb-classifier.qza

qiime feature-classifier classify-sklearn \
  --i-classifier $silva138 \
  --i-reads qiime2/qza/seqs-dada2.qza \
  --o-classification qiime2/qza/taxonomy.qza
```

(La `\` al final de una línea indica que el comando continúa en la siguiente).

### Permisos

Observa la primera columna de `ls -l`:

```bash
ls -l
## -rw-r--r--. 1 lab13 lab13 17M Nov  5 17:55 flights.csv
## drwxr-xr-x. 2 lab13 lab13   6 Nov  5 18:40 practica
```

Esa cadena de 10 caracteres se lee así:

```
 -   rw-   r--   r--
 │    │     │     └── Otros (o): el resto de los usuarios
 │    │     └──────── Grupo (g)
 │    └────────────── Usuario dueño (u)
 └─────────────────── Tipo: - = archivo, d = directorio
```

Cada bloque tiene tres posiciones: **r** (leer), **w** (escribir), **x** (ejecutar). Un `-` significa que ese permiso no está.

En el ejemplo, para `flights.csv`, el dueño (`lab13`) puede leer y modificar el archivo, mientras que el grupo y los demás solo pueden leerlo. Ninguno puede ejecutarlo (no es un programa).

| Permiso | En un archivo | En un directorio |
|:---:|---|---|
| `r` | Leer su contenido | Listar lo que contiene |
| `w` | Modificar su contenido | Crear, borrar o renombrar archivos dentro |
| `x` | Ejecutarlo como programa o script | Entrar en él con `cd` |

### `chmod`: cambiar permisos

**Forma simbólica** (la más fácil de leer): `quién` + `+` (dar) o `-` (quitar) + `permiso`.

| Ejemplo | Significado |
|---|---|
| `chmod u+x script.sh` | Da permiso de ejecución al usuario dueño |
| `chmod u-x script.sh` | Quita permiso de ejecución al usuario dueño |
| `chmod o-rw datos.csv` | Quita a "otros" los permisos de lectura y escritura |
| `chmod a+rx script.sh` | Todos (`a` = u+g+o) pueden leer y ejecutar |

**Forma numérica (octal).** Cada permiso tiene un valor: **r = 4, w = 2, x = 1**. Se suman para cada bloque (u, g, o):

| Número | Permisos | Suma |
|:---:|:---:|:---:|
| 7 | `rwx` | 4+2+1 |
| 6 | `rw-` | 4+2 |
| 5 | `r-x` | 4+1 |
| 4 | `r--` | 4 |
| 0 | `---` | 0 |

Los más usados:

```bash
chmod 755 script.sh   # rwxr-xr-x : yo todo; los demás leen y ejecutan
chmod 700 script.sh   # rwx------ : solo yo puedo hacer algo con él
chmod 644 datos.csv   # rw-r--r-- : yo leo y escribo; los demás solo leen
```

> Evita `chmod 777`: permite que cualquier usuario del servidor modifique o borre tu archivo.

### Editores de texto en la terminal

Para escribir scripts necesitamos un editor de texto que funcione dentro de la terminal.

#### nano (recomendado para empezar)

```bash
nano prueba.sh
```

Escribe directamente. Los atajos aparecen en la parte inferior; el símbolo `^` significa la tecla `Ctrl`.

* **Guardar y salir:** `Ctrl + X`, luego `Y` (sí) para guardar los cambios y `Enter` para confirmar el nombre.

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/blob/main/Unidad1/Figuras/nano1.png?raw=true" alt="nano1">
</p>

<p align="center">
  <img src="https://github.com/Martinez-Gregorio-Hector/AnalisisGenomico-EcologiaFESIztacala/blob/main/Unidad1/Figuras/nano2.png?raw=true" alt="nano2">
</p>

#### vim (lo mínimo indispensable)

`vim` es un editor muy potente, pero menos intuitivo. Basta con saber lo siguiente, sobre todo **cómo salir** si se abre por accidente:

| Acción | Teclas |
|---|---|
| Abrir un archivo | `vim archivo.sh` |
| Empezar a escribir (modo inserción) | `i` |
| Dejar de escribir (volver al modo normal) | `Esc` |
| Guardar y salir | `Esc` y luego `:wq` + `Enter` |
| Salir **sin** guardar | `Esc` y luego `:q!` + `Enter` |

Para aprender más: [Tutorial de vim para principiantes](https://www.freecodecamp.org/espanol/news/como-usar-vim-tutorial-para-principiantes/).

---

## 6. Scripts de bash y ciclo `for`

### De comandos sueltos a un script

Puedes ejecutar varios comandos en una línea separándolos con `;`:

```bash
date ; who
```

Pero si una tarea se repite, es mejor guardar los comandos en un archivo de texto: un **script**. Ventajas: no hay que volver a escribirlo, se puede compartir y queda un registro exacto de lo que se hizo (reproducibilidad).

### Mi primer script

Crea el archivo con `nano prueba3.sh` y escribe:

```bash
#!/bin/bash

# Este script muestra la fecha y quién está conectado al servidor
date
who
```

* La primera línea, `#!/bin/bash` (llamada *shebang*), indica qué shell debe ejecutar el script. Va siempre en la línea 1.
* Las demás líneas que empiezan con `#` son **comentarios**: bash las ignora; sirven para explicar el código.

Hay dos formas de ejecutarlo:

```bash
bash prueba3.sh      # forma 1: se lo pasamos a bash

./prueba3.sh         # forma 2: ejecutarlo directamente...
## bash: ./prueba3.sh: Permission denied     ...¡falta el permiso x!

chmod u+x prueba3.sh
./prueba3.sh         # ahora sí funciona
```

(El `./` indica "el archivo que está en este directorio").

### Variables dentro de un script

Crea `prueba4.sh`. **Este script tiene un error: ejecútalo y encuéntralo.**

```bash
#!/bin/bash

# Probando variables
dias=10
quien="Maria"
echo "$quien se registró hace $days días"
```

<details>
<summary>Ver solución</summary>

El script imprime `Maria se registró hace  días` porque la variable se llama `dias`, pero se usa `$days`. Bash no marca error: una variable que no existe simplemente está vacía. Corrección:

```bash
echo "$quien se registró hace $dias días"
```
</details>

### El ciclo `for`

Un ciclo `for` **repite** los mismos comandos para cada elemento de una lista:

```bash
for variable in lista
do
    comandos que usan $variable
done
```

En cada vuelta, `variable` toma el siguiente valor de la lista.

**Ejemplo 1: lista escrita a mano**

```bash
#!/bin/bash

maullido=miau

for animal in gato gatito gatón
do
    echo "El $animal hace $maullido"
done
## El gato hace miau
## El gatito hace miau
## El gatón hace miau
```

**Ejemplo 2: lista generada con un comodín (el uso más común en bioinformática)**

```bash
for archivo in practica/datos/R1/*.fastq
do
    echo "Procesando $archivo"
done
```

`*.fastq` se convierte en la lista de todos los archivos `.fastq`, así que el ciclo procesa cada uno de ellos, sean 3 o 3,000.

**Ejemplo 3: lista con un rango**

```bash
for i in {1..5}
do
    echo "Muestra número $i"
done
```

---

### 📝 Ejercicio 4. Corregir un lote grande de archivos (20 min)

**Parte A. Corregir nombres.** ¿Recuerdas los 60 archivos que decían `mustra` en lugar de `muestra`? Con un ciclo `for` los renombramos todos a la vez.

Para cambiar texto dentro del nombre usaremos `${variable/viejo/nuevo}`, que reemplaza `viejo` por `nuevo` en el valor de la variable:

```bash
archivo=mustra_01_R1.fastq
echo ${archivo/mustra/muestra}
## muestra_01_R1.fastq
```

1. Entra a `practica/datos/R1`.
2. **Primero prueba sin cambiar nada** (buena práctica: usa `echo` para ver qué haría el ciclo):

   ```bash
   for archivo in mustra_*.fastq
   do
       echo mv $archivo ${archivo/mustra/muestra}
   done
   ```

3. Si lo que se imprime es correcto, quita el `echo` y vuelve a ejecutar el ciclo.
4. Comprueba con `ls` y repite el proceso en el directorio `R2`.

**Parte B. Corregir el contenido de muchos archivos.** Ahora el error está *dentro* de los archivos. Regresa a `practica` y crea 20 archivos FASTA con un error de captura (copia y pega este comando; ya conoces todas sus partes):

```bash
cd ~/Documents/Curso_UJED/TU_NOMBRE/practica
mkdir secuencias && cd secuencias
for i in {01..20}; do echo -e ">seq_$i Hommo sapiens\nACGTACGT" > secuencia_$i.fasta; done
```

1. Revisa uno de los archivos con `cat secuencia_01.fasta`. ¿Cuál es el error?
2. ¿Cuántos archivos tienen el error? Usa `grep -l "Hommo" *.fasta | wc -l`.
3. Corrige los 20 archivos con un solo comando:

   ```bash
   sed -i 's/Hommo/Homo/' *.fasta
   ```

   `sed 's/viejo/nuevo/'` sustituye texto y `-i` guarda el cambio en el mismo archivo (sin preguntar, ¡cuidado!).
4. Verifica: `grep -l "Hommo" *.fasta | wc -l` debe dar `0`.

> Piensa cuánto tiempo te habría tomado abrir, corregir y guardar 20 archivos (o 2,000) uno por uno.

---

## 7. Ejercicio integrador

**Objetivo:** escribir un script que, a partir de `flights.csv`, cree un archivo con los vuelos de cada aerolínea y un reporte con cuántos vuelos tiene cada una.

### Requisitos

Tu script `separa_vuelos.sh` debe:

1. Empezar con `#!/bin/bash` e incluir un comentario con tu nombre y qué hace el script.
2. Guardar en **variables** el nombre del archivo de datos (`flights.csv`) y el nombre del directorio de resultados (`resultados_aerolineas`).
3. Crear el directorio de resultados (`mkdir -p`).
4. Crear el archivo `resumen.txt` dentro del directorio de resultados, con un título en la primera línea (usa `>`).
5. Usar un ciclo **`for`** que recorra las aerolíneas `AA CO DL UA WN` y, para cada una:
   * imprima en pantalla qué aerolínea está procesando;
   * guarde sus vuelos en `vuelos_<AEROLINEA>.csv` dentro del directorio de resultados (usa `grep` y `>`);
   * agregue al resumen una línea con la aerolínea y su número de vuelos (usa `>>`).
6. Al final, mostrar el contenido de `resumen.txt`.
7. Tener permiso de ejecución y correrse con `./separa_vuelos.sh`.

### Pistas

* En el `grep`, la aerolínea va entre comillas dentro del archivo (`"AA"`). Para buscarla usando una variable, escribe: `grep "\"$aerolinea\"" $datos`
* Para guardar en una variable el **resultado** de un comando se usa `$( )`:

  ```bash
  n=$(wc -l < archivo.csv)     # el < hace que wc imprima solo el número
  echo $n
  ```

* Estructura sugerida (completa los `____`):

  ```bash
  #!/bin/bash
  # Autor: ____
  # Descripción: ____

  datos=____
  salida=____

  mkdir -p $salida
  echo "Vuelos por aerolínea" > ____

  for aerolinea in AA CO DL UA WN
  do
      echo "Procesando $aerolinea..."
      grep "\"$aerolinea\"" $datos > ____
      n=$(wc -l < ____)
      echo "$aerolinea $n" >> ____
  done

  cat ____
  ```

### Resultado esperado

```
Procesando AA...
Procesando CO...
Procesando DL...
Procesando UA...
Procesando WN...
Vuelos por aerolínea
AA 3244
CO 70032
DL 2641
UA 2072
WN 45343
```

Verifica con `ls -lh resultados_aerolineas/` que se crearon los 5 archivos `.csv`.

<details>
<summary>Ver solución</summary>

```bash
#!/bin/bash
# Autor: Hector Martinez
# Descripción: separa flights.csv en un archivo por aerolínea
#              y genera un resumen con el número de vuelos de cada una

datos=flights.csv
salida=resultados_aerolineas

mkdir -p $salida
echo "Vuelos por aerolínea" > $salida/resumen.txt

for aerolinea in AA CO DL UA WN
do
    echo "Procesando $aerolinea..."
    grep "\"$aerolinea\"" $datos > $salida/vuelos_$aerolinea.csv
    n=$(wc -l < $salida/vuelos_$aerolinea.csv)
    echo "$aerolinea $n" >> $salida/resumen.txt
done

cat $salida/resumen.txt
```

```bash
chmod u+x separa_vuelos.sh
./separa_vuelos.sh
```
</details>

### Reto opcional (si terminas antes)

1. Modifica el script para procesar también los destinos `ATL DFW LAX` (pista: un segundo ciclo `for` que busque en la columna de destino).
2. Agrega al resumen el número de vuelos **cancelados** de cada aerolínea (pista: `grep` del archivo de la aerolínea y `cut -d, -f12 | grep -c 1`).

---

## Resumen de comandos

| Comando | Para qué sirve |
|---|---|
| `pwd` | Mostrar en qué directorio estoy |
| `ls -lh` | Listar archivos con detalles |
| `cd` | Cambiar de directorio |
| `mkdir -p` | Crear directorios |
| `touch` | Crear archivos vacíos |
| `cp` / `cp -r` | Copiar archivos / directorios |
| `mv` | Mover o renombrar |
| `rm` / `rm -r` / `rmdir` | Borrar archivos / directorios (¡sin papelera!) |
| `cat`, `head`, `tail`, `less` | Ver el contenido de archivos |
| `wc -l` | Contar líneas |
| `grep` | Buscar texto dentro de archivos |
| `find` | Buscar archivos por nombre |
| `cut`, `sort`, `uniq -c` | Extraer columnas, ordenar y contar valores |
| `sed -i 's/a/b/'` | Reemplazar texto dentro de archivos |
| `\|` | Enviar la salida de un comando al siguiente |
| `>` / `>>` | Guardar la salida en un archivo (sobrescribir / agregar) |
| `chmod` | Cambiar permisos |
| `nano`, `vim` | Editores de texto |
| `for ... do ... done` | Repetir comandos para cada elemento de una lista |
| `* ? [ ] { }` | Comodines y expansión con llaves |
