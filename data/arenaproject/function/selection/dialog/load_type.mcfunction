####################################################################
## Chiamata da arenaproject:selection/dialog/route/* || pages/hub ##
## Esecutore: il giocatore                                        ##
## Macro: t (tipo 1..4), i (indice abilità)                       ##
## Copia in arenaproject:selection view.type i dati               ##
## del tipo, più index (i) e ID del giocatore                     ##
####################################################################

# Dati dei tipi (tolti a fine selezione, round e partita)
execute unless data storage arenaproject:selection types run function arenaproject:selection/load/types

$data modify storage arenaproject:selection view.type set from storage arenaproject:selection types.list[$(t)]
$data modify storage arenaproject:selection view.type.index set value $(i)
execute store result storage arenaproject:selection view.type.ID int 1 run scoreboard players get @s ap.ID
