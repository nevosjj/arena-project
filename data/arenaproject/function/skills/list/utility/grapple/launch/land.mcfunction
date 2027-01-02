######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/launch/tick ##
## Esecutore: il gancio                                             ##
## Macro: i suoi data (ID, minDistance, xp, boost, speed)           ##
## Fine del lancio. A terra nessuna spinta: resta lo slancio del    ##
## volo. Contro il muro del gancio un saltino, che fa salire sul    ##
## bordo se è a portata. Poi il premio, se il volo è stato lungo    ##
######################################################################

execute if entity @s[tag=grapple.wall] if score @s ap.temp3 matches ..3000 run tag @s add grapple.hop
execute if entity @s[tag=grapple.hop] store result storage arenaproject:game_memory impulse.x double 0.00025 run data get entity @s data.v.x 1000
execute if entity @s[tag=grapple.hop] store result storage arenaproject:game_memory impulse.z double 0.00025 run data get entity @s data.v.z 1000
execute if entity @s[tag=grapple.hop] run data modify storage arenaproject:game_memory impulse.y set value 0.45d
$execute if entity @s[tag=grapple.hop] as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/auxiliary/impulse/apply

# Distanza percorsa, da dove è partito
$data modify storage arenaproject:game_memory grapple_flight.px set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.py set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.pz set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[2]
data modify storage arenaproject:game_memory grapple_flight.tx set from entity @s data.start[0]
data modify storage arenaproject:game_memory grapple_flight.ty set from entity @s data.start[1]
data modify storage arenaproject:game_memory grapple_flight.tz set from entity @s data.start[2]
execute store result score @s ap.temp3 run compute default float arenaproject:skills/grapple/distance
data remove storage arenaproject:game_memory grapple_flight

$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound item.lead.untied player @a ~ ~ ~ 1.5 0.9
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound entity.breeze.land player @a ~ ~ ~ 1.5 1
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run particle cloud ~ ~0.1 ~ 0.3 0.05 0.3 0.05 10 force

$execute if score @s ap.temp3 matches $(minDistance).. as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/reward/give {xp:$(xp),boost:$(boost),speed:$(speed)}
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
