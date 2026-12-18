#####################################################
## Chiamata da phoenix_egg/check_death             ##
## Esecutore e posizione: il giocatore a 0 di vita ##
## Macro: arenaproject:game_memory phoenix (ID)    ##
## Il suo uovo, se c'è, comincia la rinascita      ##
#####################################################

$execute unless entity @e[type=interaction,tag=phoenix_egg.summon,scores={ap.ID=$(ID)}] run return 0

# Attesa (rebirthDelay: quanto la melodia)
$tag @e[type=interaction,tag=phoenix_egg.summon,scores={ap.ID=$(ID)},limit=1] add phoenix_egg.hatching
$execute store result score @e[type=interaction,tag=phoenix_egg.hatching,scores={ap.ID=$(ID)},limit=1] ap.counter.ultimate2 run data get storage arenaproject:ability_data/ultimate skills[{meta:{abilityName:"phoenix_egg"}}].technical.rebirthDelay

function arenaproject:skills/list/ultimate/phoenix_egg/start
