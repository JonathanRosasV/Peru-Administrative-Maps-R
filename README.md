# MapasDelPeru

*Maps of Peru at national, department, province and district level in R, using GADM administrative boundaries.*

Mapas del Peru a nivel nacional, departamental, provincial y distrital con R.

## Requisitos

- R >= 4.1
- Paquetes: `geodata`, `sf`, `dplyr` y `ggplot2` (el script los instala con `pacman` si faltan).

## Uso

```r
source("Mapas del Peru.R")
```

El script descarga los limites administrativos de [GADM 4.1](https://gadm.org) con `geodata::gadm()` y genera mapas del pais, departamentos, provincias y distritos, con ejemplos para el departamento y la provincia de Lima. Los archivos se guardan en una carpeta temporal.
