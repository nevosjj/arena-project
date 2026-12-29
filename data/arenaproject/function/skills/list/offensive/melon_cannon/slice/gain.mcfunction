###############################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/slice/collect ##
## Esecutore e posizione: chi raccoglie, sotto i 100 XP | Macro: xp          ##
## Niente bonus dalla Canzone del Potere                                     ##
###############################################################################

# Statistiche post-partita (prima dell'aumento)
$data modify storage arenaproject:game_memory xpStats set value {objective:"slice_xp_generated",gain:$(xp)}
function arenaproject:experience/stats with storage arenaproject:game_memory xpStats

# Aggiunta di esperienza, al massimo 100
$scoreboard players add @s ap.experience_level $(xp)
execute if score @s ap.experience_level matches 101.. run scoreboard players set @s ap.experience_level 100
execute store result storage arenaproject:game_memory temporary_exp.expGain int 1 run scoreboard players get @s ap.experience_level
function arenaproject:experience/macro with storage arenaproject:game_memory temporary_exp
stopsound @s * entity.player.levelup

# Feedback
playsound entity.generic.eat player @a ~ ~ ~ 1.2 1.3
playsound entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.5
