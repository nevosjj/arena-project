##########################################################
## Chiamata da arenaproject:match/intro/tick (11s)      ##
## Fine della presentazione: testi e stand tolti,       ##
## mappa piazzata, spettatori al loro punto, poi come   ##
## prima: tp agli spawn, cancelli, selezione            ##
## (arenaproject:match/start)                           ##
##########################################################

# Testi, orologio, danni di nuovo normali
function arenaproject:match/intro/stop

# Stand tolto, poi mappa
fill 110 0 20 118 11 28 air
function arenaproject:map/place with storage arenaproject:map_data/1v1 temporary

# Spettatori: punto spectate della mappa
execute as @a[tag=ap.spectator,gamemode=spectator] run function arenaproject:lobby/spectate_tp with storage arenaproject:map_data/1v1 temporary

# Teletrasporto
function arenaproject:map/teleport with storage arenaproject:map_data/1v1 temporary

# Cancelli
function arenaproject:map/bars with storage arenaproject:map_data/1v1 temporary

# Inizio partita (selezione delle abilità)
function arenaproject:match/start
