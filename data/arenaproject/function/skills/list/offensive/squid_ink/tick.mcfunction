################################################################
## Chiamata da arenaproject:tick/skills                       ##
## Esecutore e posizione: un giocatore che sta spruzzando     ##
## Un proiettile ogni interval tick, dove guarda in quel      ##
## momento. Finita la durata, da morto, stordito o disarmato  ##
## si ferma                                                   ##
################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/offensive/squid_ink/end
execute if score @s ap.effect.stunned matches 0.. run return run function arenaproject:skills/list/offensive/squid_ink/end
execute if score @s ap.effect.disarmed matches 0.. run return run function arenaproject:skills/list/offensive/squid_ink/end
execute unless score @s ap.duration.offensive matches 1.. run return run function arenaproject:skills/list/offensive/squid_ink/end

scoreboard players remove @s ap.duration.offensive 1
execute if score @s ap.counter.offensive matches 1.. run scoreboard players remove @s ap.counter.offensive 1
execute if score @s ap.counter.offensive matches 1.. run return 0

# Proiettile
execute store result storage arenaproject:game_memory ink.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/offensive/squid_ink/source with storage arenaproject:game_memory ink
data remove storage arenaproject:game_memory ink
