###################################################################
## Chiamata da arenaproject:skills/activations/types/utility     ##
## (a ogni tick in cui il tasto è premuto)                       ##
## Esecutore e posizione: il giocatore con il Rampino in uso     ##
## Riattivazione: si fa lanciare dal gancio, se ha rilasciato il ##
## tasto dopo il primo lancio e non è immobilizzato              ##
###################################################################

advancement revoke @s only arenaproject:skills/utility

# Il gancio ha appena preso: può essere ancora la pressione del lancio. Decide il rilascio (hook/armed)
execute unless entity @s[tag=grapple.armed] run scoreboard players add @s ap.grapple.presses 1
execute unless entity @s[tag=grapple.armed] run return run scoreboard players set @s ap.grapple.hold 2

execute if data storage arenaproject:game_memory round{ended:1b} run return fail

# Immobilizzato: il gancio resta, ma non ci si può far lanciare
execute if score @s ap.effect.immobilized matches 1.. run data modify storage arenaproject:game_memory movement_check set value {skillTYPE_txt:"utility"}
execute if score @s ap.effect.immobilized matches 1.. if function arenaproject:effects/immobilize/check run return fail

execute store result storage arenaproject:game_memory grapple_press.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/grapple/pull with storage arenaproject:game_memory grapple_press
data remove storage arenaproject:game_memory grapple_press
