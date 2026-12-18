######################################################################
## Chiamata da arenaproject:skills/auxiliary/charging/release       ##
## Esecutore e posizione: il caster                                 ##
## Macro: data dell'abilità (ID, durationPerCharge)                 ##
## Comincia lo spruzzo: durationPerCharge tick per carica           ##
## ap.duration.offensive -> tick di spruzzo rimasti                 ##
## ap.counter.offensive  -> tick al prossimo proiettile (0: subito) ##
## ap.squid_ink.hits     -> colpi a segno sui giocatori             ##
######################################################################

# Fonte dei proiettili (la toglie squid_ink/end, o match/clean/macro_tags)
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].ink set from storage arenaproject:game_memory players[{ID:$(ID)}].charging

$execute store result score @s ap.duration.offensive run compute entity @s integer {type:"minecraft:mul",inputs:[$(durationPerCharge),{type:"minecraft:score",score:"ap.charging.amount",target:{type:"context",target:"this"},fallback:1}]}
scoreboard players set @s ap.counter.offensive 0
scoreboard players set @s ap.squid_ink.hits 0
tag @s remove squid_ink.rainbow
tag @s add squid_ink.active

# Feedback
playsound entity.squid.squirt player @a ~ ~ ~ 2 1
playsound entity.player.burp player @a ~ ~ ~ 2 1
