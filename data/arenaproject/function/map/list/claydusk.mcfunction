#############################################################
## Chiamata da arenaproject:map/place (macro mapStructure) ##
## Dimensione: arenaproject:world                          ##
## Piazza la mappa e mette l'ora del suo cielo             ##
#############################################################

place template arenaproject:map/claydusk -24 20 -24 none none

function arenaproject:sky/open {open:1000000,normal:1000060,overtime:1400000,calm:1800000}