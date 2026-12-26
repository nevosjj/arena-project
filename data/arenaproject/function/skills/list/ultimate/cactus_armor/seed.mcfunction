#######################################################################
## Chiamata da arenaproject:tick/skills                              ##
## Esecutore: un pezzo che spunta da solo (tronco o fiore)           ##
## Al secondo tick di vita cresce: prima il client non lo animerebbe ##
#######################################################################

scoreboard players add @s ap.animation 1
execute if score @s ap.animation matches 2.. run function arenaproject:skills/list/ultimate/cactus_armor/open
