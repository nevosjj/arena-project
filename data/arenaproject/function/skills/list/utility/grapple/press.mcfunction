################################################################
## Chiamata da arenaproject:skills/activations/types/utility  ##
## (a ogni tick in cui il tasto è premuto)                    ##
## Esecutore e posizione: il giocatore con grapple.test       ##
## PROTOTIPO: solo volo e corda. Primo uso: lancia il gancio. ##
## Secondo, a gancio piantato: ti tira                        ##
## ap.grapple.hold: tick senza premere, a 0 il tasto è stato  ##
## rilasciato (scende in arenaproject:tick/skills)            ##
################################################################

advancement revoke @s only arenaproject:skills/utility

# È ancora la pressione di prima
execute if score @s ap.grapple.hold matches 1.. run return run scoreboard players set @s ap.grapple.hold 5
scoreboard players set @s ap.grapple.hold 5

execute if data storage arenaproject:game_memory round{ended:1b} run return fail

execute store result storage arenaproject:game_memory grapple_press.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/grapple/route with storage arenaproject:game_memory grapple_press
data remove storage arenaproject:game_memory grapple_press
