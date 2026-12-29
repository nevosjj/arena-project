################################################
## Chiamato da ADVANCEMENT                    ##
## ADVANCEMENT: arenaproject:skills/offensive ##
################################################

## Revocazione advancement
advancement revoke @s only arenaproject:skills/offensive

## Disarmato: niente offensiva (di norma non arriva nemmeno: la spada non c'è)
execute if score @s ap.effect.disarmed matches 0.. run return fail

## Sta caricando un'abilità a carica: il tasto è ancora premuto (arenaproject:skills/auxiliary/charging/tick)
execute if entity @s[tag=offensive.charging] run return run scoreboard players set @s ap.charging.hold 1

## Sputo di seppia in corso: niente altre offensive
execute if entity @s[tag=squid_ink.active] run return fail

## Immobilizzato: niente abilità di movimento
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"offensive"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

# Check tra un uso e l'altro (Il cui feedback NON viene restituito al player per evitare spam)
execute if score @s ap.cooldown.offensive matches 1.. run return fail

# Check esperienza (Il cui feedback NON viene restituito al player per evitare spam)
execute if score @s ap.antispam.offensive matches 1.. if score @s ap.experience_level < @s ap.experience_cost run return fail

# Check esperienza (Il cui feedback viene restituito al player)
execute unless score @s ap.antispam.offensive matches 1.. if score @s ap.experience_level < @s ap.experience_cost run return run function arenaproject:skills/activations/limit/offensive

# Aggiunta cooldown tra un uso e l'altro
scoreboard players set @s ap.cooldown.offensive 5

## CHECK CONDIZIONE DI ATTIVAZIONE
# Prepara ambiente nel datapath
execute if score @s ap.condition.offensive matches 1 run data modify storage arenaproject:game_memory temporary.condition.skillTYPE_txt set value "offensive"
execute if score @s ap.condition.offensive matches 1 run function arenaproject:skills/activations/trigger/general/setup with storage arenaproject:game_memory temporary.condition

# Fail del check
execute if score @s ap.condition.offensive matches 2 run return run function arenaproject:skills/activations/trigger/general/block with storage arenaproject:game_memory temporary.condition

# Aggiunta dei dati sensibili al costo
execute store result storage arenaproject:game_memory temporary.activation.abilityCost int 1.0 run scoreboard players get @s ap.experience_cost

# Rimozione esperienza con le informazioni con le macro del costo
function arenaproject:experience/remove with storage arenaproject:game_memory temporary.activation

# Inserimento tipo
data modify storage arenaproject:game_memory temporary.activation.skillTYPE_txt set value "offensive"

# Chiamata di funzione
function arenaproject:skills/activations/flow/generic