############################################################
## Chiamata da impaled/start || balloon/drop || se stessa ##
## Esecutore: l'entità da posare | ap.temp = passi fatti  ##
## (chi chiama lo mette a 0)                              ##
## Scende di mezzo blocco alla volta finché sotto c'è un  ##
## blocco solido, poi si posa sulla sua faccia di sopra.  ##
## Al massimo 24 passi (12 blocchi): poi resta dov'era    ##
############################################################

execute if score @s ap.temp matches 24.. run return 0
execute if block ~ ~-0.05 ~ #minecraft:blocks_motion positioned ~ ~-0.05 ~ align y positioned ~ ~1 ~ run return run tp @s ~ ~ ~
scoreboard players add @s ap.temp 1
execute positioned ~ ~-0.5 ~ run function arenaproject:animation/deaths/general/ground
