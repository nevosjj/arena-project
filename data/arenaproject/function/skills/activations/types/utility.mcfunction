##############################################
## Chiamato da ADVANCEMENT                  ##
## ADVANCEMENT: arenaproject:skills/utility ##
##############################################

## Rampino di prova (arenaproject:admin/main/grapple): il tasto è suo
execute if entity @s[tag=grapple.test] run return run function arenaproject:skills/list/utility/grapple/press

## Immobilizzato: niente abilità di movimento
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"utility"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

## Preparazione datapath specifico
data modify storage arenaproject:game_memory temporary.cd_check.skillTYPE_txt set value "utility"

## Inizializza controllo ricariche 
function arenaproject:skills/activations/check/cooldown with storage arenaproject:game_memory temporary.cd_check

## Check fail
execute if entity @s[tag=utility.cooldown.failed] run return run function arenaproject:skills/activations/limit/utility

## Inizalizza controllo condizioni
data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "utility"
function arenaproject:skills/activations/check/condition with storage arenaproject:game_memory temporary.condition

## Check fail
execute if score @s ap.condition.utility matches 2 run data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "utility"
execute if score @s ap.condition.utility matches 2 run return run function arenaproject:skills/activations/trigger/general/block with storage arenaproject:game_memory temporary.condition

# Inserimento tipo
# hotbarIndex serve a cercare l'indice dell'abilità nella hotbar per sostituire l'item
# skillTYPE serve a cercare l'indice del tipo della skill tra la lista abilità
tag @s add execute_item_removal
data modify storage arenaproject:game_memory temporary.activation.hotbarIndex set value 1
data modify storage arenaproject:game_memory temporary.activation.skillTYPE_txt set value "utility"

# Chiamata di funzione
function arenaproject:skills/activations/flow/generic