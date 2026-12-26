##########################################################
## Chiamata da nevlobby:match/call_api (API setup)      ##
## Legge: nevlobby:outbox request (mode, options)       ##
## Prepara l'arena senza giocatori: dati del gioco      ##
## (ripartono puliti a ogni partita), mappa casuale,    ##
## record della partita. La mappa la piazza             ##
## arenaproject:match/intro/end, dopo la presentazione. ##
## Accende il tick di Arena (arenaproject:lobby active) ##
##########################################################

# Arena occupata: da qui gira arenaproject:tick/main, fino a lobby/close
data modify storage arenaproject:lobby active set value 1b

# Chunk della mappa (già caricati dal load) e cielo della dimensione
function arenaproject:map/load
function arenaproject:sky/reset

# Storage abilità
function arenaproject:data/abilities/offensive
function arenaproject:data/abilities/utility
function arenaproject:data/abilities/support
function arenaproject:data/abilities/ultimate

# Storage modalità, mappe, potenziamenti (arenaproject:data/*/<modalità>)
function arenaproject:lobby/setup/data with storage nevlobby:outbox request

# Opzioni della custom: solo i valori cambiati dal master, con gli stessi nomi dei campi della modalità (vedi lobby/register)
execute if data storage nevlobby:outbox request.options run data modify storage arenaproject:match_data mode merge from storage nevlobby:outbox request.options

# Vite x2 (su MC un cuore vale 2.0 hp): lo storage è appena ricaricato, quindi raddoppia una volta sola
execute store result storage arenaproject:match_data mode.playerLives float 2.0 run data get storage arenaproject:match_data mode.playerLives

# Mappa casuale tra quelle della modalità, in arenaproject:map_data current
execute store result storage arenaproject:map_data current.count int 1 run data get storage arenaproject:map_data list
function arenaproject:match/setup/extract_info with storage arenaproject:map_data current

# Record della partita (prima di arenaproject:map/place, che ci scrive il nome della mappa)
function arenaproject:recording/actions/new
data modify storage arenaproject:match_recorder actual_match.type set from storage nevlobby:outbox request.mode

# La mappa si piazza dopo la presentazione (arenaproject:match/intro/end): lo stand sta nella stessa zona
