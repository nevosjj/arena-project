####################################################################
## Chiamata da arenaproject:summon/create                         ##
## || arenaproject:summon/incoming_damage                         ##
## Esecutore: l'evocazione (hitbox)                               ##
## Aggiorna il testo dell'indicatore vita (passeggero della       ##
## hitbox): colpi rimasti (cuore della cavalcatura) col tag       ##
## summon.hits, altrimenti HP (cuore rosso).                      ##
####################################################################

execute store result storage arenaproject:game_memory summonHealth.hp int 1 run scoreboard players get @s ap.summon.health
execute if score @s ap.summon.health matches ..-1 run data modify storage arenaproject:game_memory summonHealth.hp set value 0
data modify storage arenaproject:game_memory summonHealth.sprite set value "hud/heart/full"
execute if entity @s[tag=summon.hits] run data modify storage arenaproject:game_memory summonHealth.sprite set value "hud/heart/vehicle_full"
function arenaproject:summon/health_text with storage arenaproject:game_memory summonHealth
data remove storage arenaproject:game_memory summonHealth
