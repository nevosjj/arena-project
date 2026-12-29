############################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage       ##
## Esecutore: chi è in guardia | Fonte: game_memory targetSource (ID)     ##
## Danno di abilità parato, da qualsiasi fonte: proiettili, aree, fiamme, ##
## evocazioni (nei loro data c'è l'ID del proprietario).                  ##
## disarm.parried (fino alla fine di apply_damage): il danno si salta e   ##
## gli effetti della damage_consequence non attaccano (effects/*/apply).  ##
## La damage_consequence gira lo stesso: è lei che toglie i proiettili    ##
############################################################################

# A round finito il danno è già annullato
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

tag @s add disarm.parried
data modify storage arenaproject:game_memory disarm_parry.ID set from storage arenaproject:game_memory targetSource.ID
function arenaproject:skills/list/utility/disarm/parry/strike
