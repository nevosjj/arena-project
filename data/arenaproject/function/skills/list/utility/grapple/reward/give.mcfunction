######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/launch/land ##
## Esecutore e posizione: il caster, dopo un volo lungo             ##
## Macro: xp, boost (tick di velocità), speed (bonus, 0-1)          ##
## XP come le angurie del Cannone di Meloni: niente bonus dalla     ##
## Canzone del Potere, e lo scarto oltre 100 va nelle statistiche.  ##
## Velocità: scala in reward/tick. Se è già attiva riparte          ##
######################################################################

# XP (statistiche prima dell'aumento)
$data modify storage arenaproject:game_memory xpStats set value {objective:"grapple_xp_generated",gain:$(xp)}
function arenaproject:experience/stats with storage arenaproject:game_memory xpStats
$scoreboard players add @s ap.experience_level $(xp)
execute if score @s ap.experience_level matches 101.. run scoreboard players set @s ap.experience_level 100
execute store result storage arenaproject:game_memory temporary_exp.expGain int 1 run scoreboard players get @s ap.experience_level
function arenaproject:experience/macro with storage arenaproject:game_memory temporary_exp
stopsound @s * entity.player.levelup

# Velocità
$scoreboard players set @s ap.grapple.boost $(boost)
attribute @s minecraft:movement_speed modifier remove arenaproject:grapple/speed
$attribute @s minecraft:movement_speed modifier add arenaproject:grapple/speed $(speed) add_multiplied_base

# Feedback
playsound entity.experience_orb.pickup player @s ~ ~ ~ 0.8 1.2
playsound entity.breeze.slide player @a ~ ~ ~ 1 1.4
particle electric_spark ~ ~0.6 ~ 0.3 0.4 0.3 0.3 14 force
function arenaproject:health/auxiliary/actionbar
