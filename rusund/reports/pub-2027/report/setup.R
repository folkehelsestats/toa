
workdir <- file.path(getwd(), "..")
curdir <- normalizePath(workdir)
## pth2025 <- file.path(here::here("rusund/reports/pub-2025"))

source("https://raw.githubusercontent.com/folkehelsestats/toa/refs/heads/main/rusund/setup.R")

funs <- c("hdir-color.R",
          "fun-percent.R",
          "fun-age.R",
          "fun-graph.R",
          "fun-bar.R",
          "fun-percent-weighted.R",
          "fun-units.R",
          "fun-simple-graph.R",
          "fun-ci-graph.R")

fun_url <- "https://raw.githubusercontent.com/folkehelsestats/toa/refs/heads/main/rusund/functions"

invisible(
  mapply(function(x) source(file.path(fun_url, x), echo = FALSE), funs)
)

# Sti til datasettet
source("https://raw.githubusercontent.com/folkehelsestats/rusus/refs/heads/main/folder-path.R")

library(highdir)

## Data 2026
## --------------------------------------------------
DT <- fread(file.path(Rususdata, "Rusus_2026", "rtu20261123.csv"))
dt <- as.data.table(DT)

## Data 2012 - 2025
## --------------------------------------------------
## ddt <- readRDS(file.path(Rususdata, "Rusus_2012_2023/arkiv/data_2012_2024.rds")) #this need clean-history.R
DD <- readRDS(file.path(Rususdata, "Rusus_samlet", "rusus_2012_2025.rds")) # has been cleaned with clean-history.R

# Normaliserer vekt for 2005 til 1
## ddt[year == 2005, vekt := vekt/mean(vekt, na.rm=TRUE)]

dt26 <- copy(dt)
dt26[, vekt2 := vekt] #standardized colnames as in the previous dataset
dd <- copy(DD)

colsAll <- intersect(names(dt26), names(dd))

colDel <- setdiff(names(dd), colsAll)

dt26 <- dt26[, ..colsAll]
dd[, (colDel) := NULL]

ddt <- data.table::rbindlist(list(dd, dt26), use.names = TRUE, ignore.attr = TRUE)


## ## Gir norsk tekster i highchart
## options(highcharter.lang = list(
##   contextButtonTitle = "Eksport figur",
##   downloadPNG = "Last ned PNG",
##   downloadJPEG = "Last ned JPEG",
##   downloadPDF = "Last ned PDF",
##   downloadSVG = "Last ned SVG",
##   downloadCSV = "Last ned CSV",
##   downloadXLS = "Last ned Excel-fil"
## ))
