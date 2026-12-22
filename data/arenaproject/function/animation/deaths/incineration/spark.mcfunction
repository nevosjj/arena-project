####################################################
## Chiamata da animation/deaths/incineration/burn ##
## Esecutore e posizione: la testa conficcata     ##
## Una scintilla improvvisa                       ##
####################################################

particle electric_spark ~ ~0.25 ~ 0.08 0.08 0.08 0.4 15 force
particle flame ~ ~0.2 ~ 0.05 0.05 0.05 0.02 3 force
playsound item.flintandsteel.use player @a ~ ~ ~ 1.5 1
