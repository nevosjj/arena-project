##########################################################
## Chiamata da recording:dialog/show || dialog/nav      ##
## Svuota nevlobby:recording_view: ogni pagina la       ##
## ricostruisce da zero (la partita si ricarica dallo   ##
## slot a ogni click). Vuoto, lo storage sparisce       ##
##########################################################

data remove storage nevlobby:recording_view args
data remove storage nevlobby:recording_view button
data remove storage nevlobby:recording_view dialog
data remove storage nevlobby:recording_view icon
data remove storage nevlobby:recording_view line
data remove storage nevlobby:recording_view loop
data remove storage nevlobby:recording_view match
data remove storage nevlobby:recording_view player
data remove storage nevlobby:recording_view round
data remove storage nevlobby:recording_view stats
data remove storage nevlobby:recording_view str
data remove storage nevlobby:recording_view time
