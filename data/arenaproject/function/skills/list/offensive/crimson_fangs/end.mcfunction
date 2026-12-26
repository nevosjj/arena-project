##################################################################################
## Chiamata da arenaproject:skills/list/offensive/crimson_fangs/tick || consume ##
## Esecutore: il giocatore, alla sua posizione                                  ##
## Fine di Zanne cremisi: via cariche, portata e velocità extra                 ##
## (a fine round ci pensano match/round/new e match/clean/*)                    ##
##################################################################################

scoreboard players reset @s ap.counter.offensive
scoreboard players reset @s ap.duration.offensive
scoreboard players reset @s ap.melody.fangs
tag @s remove crimson_fangs.active

# Portata normale della spada
function arenaproject:skills/auxiliary/sword/give {reach:3.0}

# Velocità normale
attribute @s minecraft:movement_speed modifier remove arenaproject:crimson_fangs/speed

# Fonte dei colpi
execute store result storage arenaproject:game_memory fangs_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/offensive/crimson_fangs/forget with storage arenaproject:game_memory fangs_end
data remove storage arenaproject:game_memory fangs_end

# Feedback
playsound minecraft:block.fire.extinguish ambient @a ~ ~ ~ 1 0.7
particle smoke ~ ~1 ~ 0.3 0.4 0.3 0.02 10
function arenaproject:health/auxiliary/actionbar
