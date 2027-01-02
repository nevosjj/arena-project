###############################################################
## Chiamata da arenaproject:skills/list/utility/grapple/pull ##
## Esecutore: il gancio. Punteggi da qui in poi:             ##
## ap.temp    -> tick dalla spinta                           ##
## ap.temp3   -> distanza dall'arrivo, o tra i due giocatori ##
## ap.counter -> la stessa, un tick prima (drag/tick)        ##
###############################################################

tag @s add grapple.pulling
scoreboard players set @s ap.temp 0
execute if entity @s[tag=grapple.hooked] run return run function arenaproject:skills/list/utility/grapple/drag/start with entity @s data
function arenaproject:skills/list/utility/grapple/launch/start with entity @s data
