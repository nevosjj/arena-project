############################################################
## Chiamata da stellar_favor/consume (stelle finite) ||   ##
## stellar_favor/tick (durata finita, morte) ||           ##
## phoenix_egg/reset                                      ##
## Esecutore: il caster                                   ##
## Unica fine di Favore Stellare (a fine round ci pensano ##
## arenaproject:match/clean/skill_state e macro_tags)     ##
############################################################

# Ricarica
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"support",hotbarIndex:2}

# Stato
tag @s remove stellar_favor.active
scoreboard players reset @s ap.counter.support
scoreboard players reset @s ap.duration.support
scoreboard players reset @s ap.stat.ability_defense
scoreboard players reset @s ap.stat.melee_defense

# Stelle rimaste e dati della cura
execute store result storage arenaproject:game_memory stellar_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/support/stellar_favor/forget with storage arenaproject:game_memory stellar_end
data remove storage arenaproject:game_memory stellar_end

# Feedback
execute at @s run playsound block.amethyst_block.resonate player @a ~ ~ ~ 2 0.7
execute at @s run playsound block.beacon.deactivate player @a ~ ~ ~ 0.5 1.8
