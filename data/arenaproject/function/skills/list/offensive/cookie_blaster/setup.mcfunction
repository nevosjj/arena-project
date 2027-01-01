########################################################################
## Chiamata da arenaproject:skills/list/offensive/cookie_blaster/init ##
## Esecutore e posizione: un biscotto appena nato                     ##
## Dati dal marker, deviazione casuale e lancio                       ##
########################################################################

# Feedback
playsound entity.armadillo.scute_drop ambient @a ~ ~ ~ 2 0

# Statistiche abilità dal marker
data modify entity @s data set from entity @e[type=marker,distance=..3,tag=cookie_blaster.marker,limit=1,sort=nearest] data

# Aggiunta deviazione
function arenaproject:skills/list/offensive/cookie_blaster/offset with entity @s data

# Sistema movimento (con deviazione)
function arenaproject:skills/list/offensive/cookie_blaster/aim with storage arenaproject:game_memory cookieTemp

# Integrazione punteggio
execute store result score @s ap.teamID run data get entity @s data.teamID

# Pulizia
data remove storage arenaproject:game_memory cookieTemp

# Rimozione tag
tag @s remove new.projectile

# Pronto
tag @s add ready