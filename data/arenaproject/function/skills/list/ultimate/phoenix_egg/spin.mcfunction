#################################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick, ogni 5 tick ##
## Esecutore e posizione: l'evocazione                                         ##
## Ogni pezzo gira di 15° e segue l'ondeggiamento su e giù                     ##
## (context_float_provider skills/phoenix_egg/bob). Il client                  ##
## spalma lo spostamento su 5 tick (teleport_duration), quindi                 ##
## il movimento è continuo. La hitbox resta ferma                              ##
#################################################################################

# Altezza di adesso
execute store result storage arenaproject:game_memory phoenix.animation int 1 run scoreboard players get @s ap.animation
data modify storage arenaproject:game_memory phoenix.y set compute default float arenaproject:skills/phoenix_egg/bob

# Pezzi
tag @s add phoenix_egg.current
execute as @e[type=block_display,tag=phoenix_egg.part,distance=..0.5] if score @s ap.ID = @e[type=interaction,tag=phoenix_egg.current,limit=1] ap.ID run function arenaproject:skills/list/ultimate/phoenix_egg/spin_part with storage arenaproject:game_memory phoenix
tag @s remove phoenix_egg.current
data remove storage arenaproject:game_memory phoenix
