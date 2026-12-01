# Mapas del Peru a nivel nacional, departamental, provincial y distrital
# Maps of Peru at national, department, province and district level (GADM 4.1)
#
# Codigo reproducible: descarga los limites administrativos de GADM con {geodata}
# y los grafica con {sf} y {ggplot2}. Requiere R >= 4.1.

if (!require("pacman")) install.packages("pacman")
pacman::p_load(geodata, sf, dplyr, ggplot2)

# Carpeta temporal para los archivos descargados
dir_datos <- file.path(tempdir(), "gadm")

# Descarga los limites de GADM para un nivel administrativo y los convierte a sf
descargar_peru <- function(nivel) {
  geodata::gadm(country = "PER", level = nivel, path = dir_datos) |>
    sf::st_as_sf()
}

per_0 <- descargar_peru(0)  # pais
per_1 <- descargar_peru(1)  # departamentos
per_2 <- descargar_peru(2)  # provincias
per_3 <- descargar_peru(3)  # distritos

# Funcion de grafico comun
mapa <- function(datos, titulo, borde = "white", grosor = 0.2) {
  ggplot(datos) +
    geom_sf(fill = "coral3", color = borde, linewidth = grosor) +
    labs(title = titulo, x = "Longitud", y = "Latitud") +
    theme_minimal()
}

mapa(per_0, "Peru", borde = "black")
mapa(per_1, "Peru: Departamentos")
mapa(per_2, "Peru: Provincias")
mapa(per_3, "Peru: Distritos", grosor = 0.05)

# Provincias del departamento de Lima (GADM separa Lima Metropolitana como "Lima Province")
mapa(filter(per_2, NAME_1 %in% c("Lima", "Lima Province")), "Lima: Provincias")

# Distritos de la provincia de Lima
mapa(filter(per_3, NAME_2 == "Lima"), "Provincia de Lima: Distritos")

# Para guardar un mapa:
# ggsave("peru_departamentos.png", mapa(per_1, "Peru: Departamentos"),
#        width = 6, height = 8, dpi = 300)
