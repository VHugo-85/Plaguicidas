# Plaguicidas y Seguridad Alimentaria: Análisis del Período de Carencia en Cultivo de Repollo

[![DOI](https://img.shields.io/badge/DOI-10.15517%2Fdg18bj58-blue)](https://doi.org/10.15517/dg18bj58)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![GitHub](https://img.shields.io/badge/GitHub-VHugo--85%2FPlaguicidas-lightgray)](https://github.com/VHugo-85/Plaguicidas)
[![R Language](https://img.shields.io/badge/Language-R-276DC3?logo=r)](https://www.r-project.org/)

## 📋 Descripción General

Este repositorio contiene el análisis de datos de la investigación titulada **"Plaguicidas y seguridad alimentaria: una evaluación del período de carencia en el cultivo de repollo (Brassica oleracea L. var. capitata) en Nicaragua"**.

El estudio fue publicado en la revista *Agronomía Costarricense* y tiene como objetivo principal identificar los plaguicidas utilizados en zonas productoras de repollo en Nicaragua e identificar el cumplimiento o incumplimiento de los intervalos previos a la cosecha.

### 📚 Referencia Bibliográfica

**DOI:** [10.15517/dg18bj58](https://doi.org/10.15517/dg18bj58)

## 🎯 Objetivos de la Investigación

El propósito de este estudio fue:

1. **Identificar** los plaguicidas utilizados en zonas productoras de repollo en Nicaragua
2. **Evidenciar** el cumplimiento o incumplimiento del intervalo previo a la cosecha (PHI - *Pre-Harvest Interval*)
3. **Determinar** la causa potencial de la presencia de residuos en el cultivo
4. **Generar insumos** que fundamenten el diseño e implementación de políticas públicas orientadas a prevenir la presencia de residuos en alimentos

## 🔬 Metodología

Este estudio utilizó una **metodología sencilla y sin precedentes** para evaluar:

- El cumplimiento de los períodos de carencia establecidos por regulaciones internacionales
- La presencia de residuos de plaguicidas en muestras de repollo post-cosecha
- La relación entre incumplimiento de PHI y contaminación residual

## 👥 Colaboradores

- **Ing. Ariadna Rebecca Sanchez Arias** - Ingeniera en Sanidad Vegetal (Colaboradora)
- **VHugo-85** - Investigador/Analista de datos

## 📊 Contenido del Repositorio

```
Plaguicidas/
├── README.md                 # Este archivo
├── data/                     # Datos crudos y procesados
├── scripts/                  # Scripts de análisis en R
├── results/                  # Resultados y figuras
└── docs/                     # Documentación adicional
```

## 🛠️ Tecnologías y Herramientas Utilizadas

### Software
- **Lenguaje de programación:** [R](https://www.r-project.org/)
- **Entorno de desarrollo:** [RStudio](https://www.rstudio.com/)

### Librerías de R
- **[tidyverse](https://www.tidyverse.org/)** - Suite completa de paquetes para manipulación, exploración y visualización de datos (dplyr, ggplot2, tidyr, readr, etc.)

### Visualización
- **Circular Bar Plots:** El código para los gráficos de barras circulares fue tomado y ajustado del repositorio [data_to_viz](https://github.com/holtzy/data_to_viz) de **Yam Holtzman**, un recurso invaluable para visualización de datos con R.

## 📝 Cómo Usar Este Repositorio

### Requisitos Previos

- **R** (versión 3.6.0 o superior)
- **RStudio** (recomendado)
- Paquetes de R: `tidyverse` (que incluye `dplyr`, `ggplot2`, `tidyr`, `readr`, etc.)

### Instrucciones de Instalación

```bash
# Clonar el repositorio
git clone https://github.com/VHugo-85/Plaguicidas.git
cd Plaguicidas
```

### Instalación de Dependencias en R

Ejecuta el siguiente código en la consola de R o RStudio:

```r
# Instalar tidyverse si no está instalado
if (!require("tidyverse")) {
  install.packages("tidyverse")
}

# Cargar la librería
library(tidyverse)
```

### Ejecución del Análisis

1. Abre RStudio
2. Navega a la carpeta del proyecto
3. Abre los scripts en la carpeta `scripts/`
4. Ejecuta el código línea por línea o completo con `Ctrl+Shift+S` (o `Cmd+Shift+S` en macOS)

Los resultados y gráficos se guardarán en la carpeta `results/`

## 🔑 Resultados Clave

[Aquí irán los hallazgos principales de la investigación]

- Plaguicidas identificados en zonas productoras de repollo
- Porcentaje de incumplimiento del período de carencia (PHI)
- Residuos detectados en muestras post-cosecha
- Recomendaciones de política pública para prevenir contaminación

## 📖 Citación

Si utilizas este trabajo en tu investigación, por favor citalo como:

```bibtex
@article{VHugo2026,
  title={Plaguicidas y seguridad alimentaria: una evaluación del período de carencia en el cultivo de repollo (Brassica oleracea L. var. capitata) en Nicaragua},
  author={VHugo-85 and Sanchez Arias, Ariadna Rebecca},
  journal={Agronomía Costarricense},
  doi={10.15517/dg18bj58},
  year={2026}
}
```

## 📄 Licencia

[Especificar la licencia del proyecto]

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commits con mensajes descriptivos (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📧 Contacto

- **GitHub:** [@VHugo-85](https://github.com/VHugo-85)
- **DOI:** [10.15517/dg18bj58](https://doi.org/10.15517/dg18bj58)

## ⚠️ Disclaimer

Este repositorio contiene datos y análisis relacionados con la seguridad alimentaria y el uso de plaguicidas en Nicaragua. La información aquí contenida es de naturaleza científica y educativa.

## 🙏 Agradecimientos

- **Yam Holtzman** y su repositorio [data_to_viz](https://github.com/holtzy/data_to_viz) por proporcionar recursos educativos valiosos sobre visualización de datos con R
- **La comunidad de R** por las excelentes librerías de análisis y visualización

## 🔗 Enlaces Relacionados

- [Revista Agronomía Costarricense](https://revistas.ucr.ac.cr/index.php/agrocr)
- [R Project](https://www.r-project.org/)
- [RStudio](https://www.rstudio.com/)
- [Tidyverse](https://www.tidyverse.org/)
- [data_to_viz - Visualización de datos con R](https://github.com/holtzy/data_to_viz)
- [FAO - Plaguicidas](https://www.fao.org/documents/search/es?query=plaguicidas)
- [Seguridad Alimentaria - Naciones Unidas](https://www.un.org/es/food-systems-summit)

---

**Última actualización:** 2026
