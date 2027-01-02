##################################################################
## Chiamata da grapple/launch/start || grapple/drag/launch      ##
## Prima: launch/measure. Dopo: storage impulse {x,y,z}         ##
## Una spinta sola, calcolata perché gravità e attrito facciano ##
## cadere il giocatore sull'arrivo. Poi il volo è del gioco: i  ##
## tasti di movimento lo deviano, come in un salto.             ##
## Tempo di volo (tick): skills/grapple/launch/time. Velocità:  ##
## launch/x, y, z, con l'attrito dell'aria dimezzato (0.955 in  ##
## orizzontale, 0.99 in verticale) e gravità 0.08               ##
##################################################################

execute store result storage arenaproject:game_memory grapple_flight.time int 1 run compute default integer arenaproject:skills/grapple/launch/time
data modify storage arenaproject:game_memory impulse.x set compute default float arenaproject:skills/grapple/launch/x
data modify storage arenaproject:game_memory impulse.y set compute default float arenaproject:skills/grapple/launch/y
data modify storage arenaproject:game_memory impulse.z set compute default float arenaproject:skills/grapple/launch/z
data remove storage arenaproject:game_memory grapple_flight
