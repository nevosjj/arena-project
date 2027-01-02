################################################################
## Chiamata da arenaproject:skills/activations/types/support  ##
## (a ogni tick in cui il tasto è premuto)                    ##
## Esecutore e posizione: il giocatore con il portale aperto  ##
## Riattivazione: torna al portale, se ha rilasciato il tasto ##
## dopo il lancio e non è immobilizzato                       ##
################################################################

advancement revoke @s only arenaproject:skills/support

# È ancora la pressione del lancio
execute unless entity @s[tag=portal.armed] run return run scoreboard players set @s ap.portal.hold 5

# Round finito: il portale si chiude al prossimo tick
execute if data storage arenaproject:game_memory round{ended:1b} run return fail

# Immobilizzato: niente abilità di movimento
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"support"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

# Viaggio, poi il portale si chiude
execute store result storage arenaproject:game_memory portal.ID int 1 run scoreboard players get @s ap.ID
tag @s add portal.traveler
function arenaproject:skills/list/support/portal/find with storage arenaproject:game_memory portal
# In volo col Rampino: il volo finisce qui
execute if entity @s[tag=grapple.active,tag=grapple.flying] run function arenaproject:skills/list/utility/grapple/cancel
tag @s remove portal.traveler
execute at @s run function arenaproject:head_text/ability {type:"support",name:"portal",entry:"display.recast"}
data remove storage arenaproject:game_memory portal
function arenaproject:skills/list/support/portal/end
