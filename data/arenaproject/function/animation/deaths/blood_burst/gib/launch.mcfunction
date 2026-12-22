##################################################
## Chiamata da animation/deaths/blood_burst/gib ##
## Esecutore: il pezzo appena nato              ##
## Spinta a caso e rotazione veloce             ##
##################################################

tag @s remove death.bb_gib_new
execute store result entity @s Motion[0] double 0.01 run random value -55..55
execute store result entity @s Motion[1] double 0.01 run random value 20..60
execute store result entity @s Motion[2] double 0.01 run random value -55..55
scoreboard players set @s ap.temp 900
function arenaproject:animation/deaths/standard/new_spin
