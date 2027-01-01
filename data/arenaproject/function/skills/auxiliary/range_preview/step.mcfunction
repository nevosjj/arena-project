#################################################################################
## Chiamata da arenaproject:skills/auxiliary/range_preview/show e da sé stessa ##
## Esecutore: il giocatore | Posizione e rotazione: il punto del percorso      ##
## ap.temp = passi rimasti. Stessi controlli, nello stesso ordine, di          ##
## arenaproject:skills/activations/trigger/raycast/recursion. Ritorna 1 se     ##
## aggancia                                                                    ##
#################################################################################

# Fine gittata o muro
execute if score @s ap.temp matches ..0 run return run function arenaproject:skills/auxiliary/range_preview/end
execute unless block ~ ~ ~ #arenaproject:skills/raycast run return run function arenaproject:skills/auxiliary/range_preview/end

# Nemico
execute unless score @s ap.ID = @a[limit=1,sort=nearest,distance=..1.5,tag=in_game,gamemode=!spectator] ap.ID as @a[distance=..1.5,tag=in_game,gamemode=!spectator] unless score @s ap.teamID = #preview ap.teamID run tag @s add range_preview.enemy
execute if entity @a[tag=range_preview.enemy] run return run function arenaproject:skills/auxiliary/range_preview/lock

# Puntino, uno ogni 3 passi
execute if score @s ap.preview.dot matches ..0 run function arenaproject:skills/auxiliary/range_preview/dot
scoreboard players remove @s ap.preview.dot 1

# Avanti
scoreboard players remove @s ap.temp 1
execute positioned ^ ^ ^0.5 run return run function arenaproject:skills/auxiliary/range_preview/step
