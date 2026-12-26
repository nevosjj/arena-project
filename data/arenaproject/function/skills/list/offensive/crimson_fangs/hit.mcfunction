#########################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt || summon_hit ##
## Esecutore: la vittima (giocatore o evocazione)                      ##
## Attaccante: damage.dealer                                           ##
## Dopo il corpo a corpo: il colpo consuma una carica e infligge       ##
## danno abilità (power). La zanna ha una linea per ogni carica        ##
## che l'attaccante aveva prima del colpo                              ##
#########################################################################

# Linee della zanna e fonte del danno
execute store result storage arenaproject:game_memory fangs.n int 1 run scoreboard players get @a[tag=damage.dealer,limit=1] ap.counter.offensive
execute store result storage arenaproject:game_memory fangs.ID int 1 run scoreboard players get @a[tag=damage.dealer,limit=1] ap.ID
function arenaproject:skills/list/offensive/crimson_fangs/source with storage arenaproject:game_memory fangs

# Danno abilità (conseguenza: zanna e suono)
execute if data storage arenaproject:game_memory targetSource run function arenaproject:skills/auxiliary/targeting/apply_damage with storage arenaproject:game_memory targetSource
data remove storage arenaproject:game_memory targetSource
data remove storage arenaproject:game_memory fangs

# Carica consumata
execute as @a[tag=damage.dealer] at @s run function arenaproject:skills/list/offensive/crimson_fangs/consume
