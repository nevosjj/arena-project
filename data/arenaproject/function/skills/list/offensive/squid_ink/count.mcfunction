#################################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/damage_consequence ##
## Esecutore e posizione: il caster che sta spruzzando | Macro: rainbowHits    ##
## Un colpo a segno in più. A rainbowHits l'inchiostro diventa arcobaleno      ##
## fino alla fine dello spruzzo (mancare un colpo non azzera il conto)         ##
#################################################################################

scoreboard players add @s ap.squid_ink.hits 1
$execute unless score @s ap.squid_ink.hits matches $(rainbowHits).. run return 0

tag @s add squid_ink.rainbow
playsound block.amethyst_block.place player @a ~ ~ ~ 2 1
