###############################################################
## Chiamata da squid_ink/tick || squid_ink/cancel ||         ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset       ##
## Esecutore e posizione: il caster                          ##
## Fine di Sputo di seppia: l'energia riprende a rigenerarsi ##
## (a fine round ci pensa match/clean/*)                     ##
###############################################################

tag @s remove squid_ink.active
tag @s remove squid_ink.rainbow
tag @s remove energy.paused
scoreboard players reset @s ap.duration.offensive
scoreboard players reset @s ap.counter.offensive
scoreboard players reset @s ap.squid_ink.hits

# Fonte dei proiettili (quelli in volo hanno la loro copia)
execute store result storage arenaproject:game_memory ink_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/offensive/squid_ink/forget with storage arenaproject:game_memory ink_end
data remove storage arenaproject:game_memory ink_end

# Feedback
playsound entity.squid.death player @a ~ ~ ~ 2 1
