##########################################################
## Chiamata da: a mano dal mondo (o da future funzioni) ##
## Cancella tutte le partite registrate nella lobby     ##
## saveIndex rimosso: la prossima partita riparte da 0  ##
##########################################################

data remove storage nevlobby:records elements
data remove storage nevlobby:records saveIndex

# Partita eventualmente aperta nel dialog
data remove storage nevlobby:recording_view match
