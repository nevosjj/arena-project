###############################################
## Chiamato da ADVANCEMENT                   ##
## ADVANCEMENT: arenaproject:skills/ultimate ##
###############################################

## Armatura cactus attivo: lo stesso tasto spara le spine
execute if entity @s[tag=cactus_armor.active] run return run function arenaproject:skills/list/ultimate/cactus_armor/press

## Immobilizzato: niente abilità di movimento
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"ultimate"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

## Preparazione datapath specifico
data modify storage arenaproject:game_memory temporary.cd_check.skillTYPE_txt set value "ultimate"

## Inizializza controllo ricariche 
function arenaproject:skills/activations/check/cooldown with storage arenaproject:game_memory temporary.cd_check

## Check fail
execute if entity @s[tag=ultimate.cooldown.failed] run return run function arenaproject:skills/activations/limit/ultimate

## Inizalizza controllo condizioni
data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "ultimate"
function arenaproject:skills/activations/check/condition with storage arenaproject:game_memory temporary.condition

## Check fail
execute if score @s ap.condition.ultimate matches 2 run data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "ultimate"
execute if score @s ap.condition.ultimate matches 2 run return run function arenaproject:skills/activations/trigger/general/block with storage arenaproject:game_memory temporary.condition

## Impostazione ricarica
# NON ESISTE, LA ULTIMATE VA USATA UNA VOLTA SOLA

# Inserimento tipo
# hotbarIndex serve a cercare l'indice dell'abilità nella hotbar per sostituire l'item
# skillTYPE serve a cercare l'indice del tipo della skill tra la lista abilità
tag @s add execute_item_removal
data modify storage arenaproject:game_memory temporary.activation.hotbarIndex set value 3
data modify storage arenaproject:game_memory temporary.activation.skillTYPE_txt set value "ultimate"
# Chiamata di funzione
function arenaproject:skills/activations/flow/generic