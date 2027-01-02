#####################################################################################
## Chiamata da grapple/flight/push || grapple/flight/arrive || grapple/flight/bump ##
## Esecutore: il giocatore da spingere (con gli stivali di outfit/*)               ##
## Dà al giocatore una velocità esatta, in qualsiasi direzione,                    ##
## senza cavalcature e senza girargli lo sguardo.                                  ##
## Prima: storage arenaproject:game_memory impulse {x,y,z}, la                     ##
## velocità voluta in blocchi a tick (assi del mondo, fino a 3.9).                 ##
## Sostituisce quella che ha: per aggiungerla, sommarla a Motion.                  ##
## La spinta la dà l'incantesimo arenaproject:impulse degli stivali,               ##
## nello stesso tick: legge gli score ap.impulse.left/up/forward                   ##
## (assi dello sguardo, 1/32 di blocco, 256 = giro completo: 255 è                 ##
## -1). Un apply_impulse per ogni bit, poi impulse/done li azzera.                 ##
## Cambiare l'incantesimo vuole il riavvio del mondo                               ##
#####################################################################################

# Velocità attuale e sguardo: la spinta è la differenza, girata sugli assi dello sguardo
data modify storage arenaproject:game_memory impulse.mx set from entity @s Motion[0]
data modify storage arenaproject:game_memory impulse.my set from entity @s Motion[1]
data modify storage arenaproject:game_memory impulse.mz set from entity @s Motion[2]
data modify storage arenaproject:game_memory impulse.yaw set from entity @s Rotation[0]
data modify storage arenaproject:game_memory impulse.pitch set from entity @s Rotation[1]
execute store result score @s ap.impulse.left run compute default integer arenaproject:skills/impulse/left
execute store result score @s ap.impulse.up run compute default integer arenaproject:skills/impulse/up
execute store result score @s ap.impulse.forward run compute default integer arenaproject:skills/impulse/forward
scoreboard players set @s ap.impulse.on 1
data remove storage arenaproject:game_memory impulse
