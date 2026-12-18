##########################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/flight/step ##
## Esecutore: il marker | Posizione: la vittima                         ##
## Rotazione: la direzione del volo                                     ##
## Giocatori nemici dell'attaccante toccati dalla vittima (box di       ##
## 1x1.8 blocchi), solo giocatori: le evocazioni non contano.           ##
## Sopra 0.7 blocchi a tick si guarda anche a metà strada.              ##
## Restituisce quanti (tag slime_punch.struck)                          ##
##########################################################################

execute positioned ~-0.5 ~ ~-0.5 run function arenaproject:skills/list/utility/slime_punch/flight/contact_box with entity @s data
execute if score @s ap.temp3 matches 700.. positioned ^ ^ ^-0.7 positioned ~-0.5 ~ ~-0.5 run function arenaproject:skills/list/utility/slime_punch/flight/contact_box with entity @s data
return run execute if entity @a[tag=slime_punch.struck]
