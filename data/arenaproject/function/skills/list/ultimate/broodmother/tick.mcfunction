####################################################################
## Chiamata da arenaproject:tick/skills                           ##
## Esecutore e posizione: l'evocazione (hitbox del ragno)         ##
## In volo: segue l'item del salto (broodmother/fly).             ##
## A terra: conto alla rovescia del salto (broodmother/rest).     ##
## Poi il ragno visivo va sulla hitbox, girato verso il bersaglio ##
####################################################################

tag @s add broodmother.current

execute if entity @s[tag=broodmother.flying] run function arenaproject:skills/list/ultimate/broodmother/fly
execute if entity @s[tag=!broodmother.flying] run function arenaproject:skills/list/ultimate/broodmother/rest

# Ragno visivo (dalla posizione nuova della hitbox)
execute at @s run function arenaproject:skills/list/ultimate/broodmother/follow

tag @s remove broodmother.current
