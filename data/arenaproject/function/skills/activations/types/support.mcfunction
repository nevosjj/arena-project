##############################################
## Chiamato da ADVANCEMENT                  ##
## ADVANCEMENT: arenaproject:skills/support ##
##############################################

## Portale aperto: lo stesso tasto riattiva l'abilità
execute if entity @s[tag=portal.active] run return run function arenaproject:skills/list/support/portal/press

## Immobilizzato: niente abilità di movimento
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"support"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

## Preparazione datapath specifico
data modify storage arenaproject:game_memory temporary.cd_check.skillTYPE_txt set value "support"

## Inizializza controllo ricariche 
function arenaproject:skills/activations/check/cooldown with storage arenaproject:game_memory temporary.cd_check

## Check fail
execute if entity @s[tag=support.cooldown.failed] run return run function arenaproject:skills/activations/limit/support

## Inizalizza controllo condizioni
data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "support"
function arenaproject:skills/activations/check/condition with storage arenaproject:game_memory temporary.condition

## Check fail
execute if score @s ap.condition.support matches 2 run data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "support"
execute if score @s ap.condition.support matches 2 run return run function arenaproject:skills/activations/trigger/general/block with storage arenaproject:game_memory temporary.condition

# Inserimento tipo
# hotbarIndex serve a cercare l'indice dell'abilità nella hotbar per sostituire l'item
# skillTYPE serve a cercare l'indice del tipo della skill tra la lista abilità
tag @s add execute_item_removal
data modify storage arenaproject:game_memory temporary.activation.hotbarIndex set value 2
data modify storage arenaproject:game_memory temporary.activation.skillTYPE_txt set value "support"

# Chiamata di funzione
function arenaproject:skills/activations/flow/generic