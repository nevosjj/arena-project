##########################################################
## Chiamata da selection:dialog/route/* || pages/hub    ##
## Esecutore: il giocatore                              ##
## Macro: t (tipo 1..4), i (indice abilità)             ##
## Copia in selection:view type i dati del tipo,        ##
## più index (i) e ID del giocatore                     ##
##########################################################

$data modify storage selection:view type set from storage selection:types list[$(t)]
$data modify storage selection:view type.index set value $(i)
execute store result storage selection:view type.ID int 1 run scoreboard players get @s ID
