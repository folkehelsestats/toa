## Andel drukket 6+ enheter siste år
## ---------------------------------

## Nevner inkluderer de som ikke har drukket siste år også dvs. drukket1=2(Nei)
dt[, drink6md := fcase(audit3 %in% 1:3, 1, #Daglig, ukenlig eller månedlig
                       audit3 %in% 4:5, 0, #sjeldenere eller aldri
                       drukket1 == 2, 0,
                       default = NA)]

dt[, drink6yr := fcase(audit3 %in% 1:4, 1, #Daglig, ukenlig, månedlig og sjeldenere
                       audit3 == 5, 0, #aldri
                       drukket1 == 2, 0,
                       default = NA)]

gender <- c("Menn", "Kvinner", "Alle")
genderKB <- data.table::data.table(v1 = 1:3, v2 = gender)

alko6yr <- c("Aldri", "Siste år")
alko6yrKB <- data.table(v1 = 0:1, v2 = alko6yr)

alko6md <- c("Sjelden eller aldri", "Månedlig eller oftere")
alko6mdKB <- data.table(v1 = 0:1, v2 = alko6md)

drk6yr <- proscat_weighted(x = "kjonn",
                           y = "drink6yr",
                           d = dt[drukket1 %notin% 8:9],
                           weight = "vekt",
                           total = TRUE)

drk6yr[alko6yrKB, on = c(drink6yr = "v1"), drink6 := i.v2]
drk6yr[drink6yr == 0, .ROW := NULL]
drk6yr[, drink6yr := NULL]

drk6md <- proscat_weighted(x = "kjonn",
                           y = "drink6md",
                           d = dt[drukket1 %notin% 8:9],
                           weight = "vekt",
                           total = TRUE)

drk6md[alko6mdKB, on = c(drink6md = "v1"), drink6 := i.v2]
drk6md[drink6md == 0, .ROW := NULL]
drk6md[, drink6md := NULL]

drk6 <- data.table::rbindlist(list(drk6yr, drk6md))

drk6[genderKB, on = c(kjonn = "v1"), gender := i.v2]
