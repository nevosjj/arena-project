##########################################################
## Chiamata da recording:dialog/show ||                 ##
## arenaproject:lobby/recording_page                    ##
## Svuota arenaproject:recording_view: ogni pagina la   ##
## ricostruisce da zero (la partita arriva dalla lobby  ##
## a ogni click). Vuoto, lo storage sparisce            ##
##########################################################

data remove storage arenaproject:recording_view args
data remove storage arenaproject:recording_view button
data remove storage arenaproject:recording_view dialog
data remove storage arenaproject:recording_view icon
data remove storage arenaproject:recording_view line
data remove storage arenaproject:recording_view loop
data remove storage arenaproject:recording_view match
data remove storage arenaproject:recording_view player
data remove storage arenaproject:recording_view round
data remove storage arenaproject:recording_view stats
data remove storage arenaproject:recording_view str
data remove storage arenaproject:recording_view time
