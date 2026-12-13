##########################################################
## Chiamata da nevlobby:match/call_api (API setup)      ##
## Legge: nevlobby:outbox request (mode, options)       ##
## Prepara l'arena senza giocatori: dati del gioco      ##
## (ripartono puliti a ogni partita), mappa casuale,    ##
## record della partita, piazzamento della mappa.       ##
## Accende il tick di Arena (arenaproject:lobby active) ##
##########################################################

# Arena occupata: da qui gira arenaproject:root/ticks/main, fino a lobby/close
data modify storage arenaproject:lobby active set value 1b

# Storage abilità
function arenaproject:match/storages/abilities/offensive
function arenaproject:match/storages/abilities/utility
function arenaproject:match/storages/abilities/support
function arenaproject:match/storages/abilities/ultimate

# Storage mappe, modalità, potenziamenti
function arenaproject:matchmaking/storages/maps/1v1
function arenaproject:matchmaking/storages/modes/1v1
function arenaproject:matchmaking/storages/powerups/1v1

# Opzioni della custom: solo i valori cambiati dal master, con gli stessi nomi dei campi della modalità (vedi lobby/register)
execute if data storage nevlobby:outbox request.options run data modify storage arenaproject:match_data/1v1 list.1v1 merge from storage nevlobby:outbox request.options

# Vite x2 (su MC un cuore vale 2.0 hp): lo storage è appena ricaricato, quindi raddoppia una volta sola
execute store result storage arenaproject:match_data/1v1 list.1v1.playerLives float 2.0 run data get storage arenaproject:match_data/1v1 list.1v1.playerLives

# Mappa casuale: indice in arenaproject:map_data/1v1 temporary.mapIndex, poi i dati della mappa nella stessa temporary
execute store result storage arenaproject:map_data/1v1 temporary.mapIndex int 1.0 run random value 0..1
function arenaproject:matchmaking/1v1/extract_info with storage arenaproject:map_data/1v1 temporary

# Record della partita (prima di place_map, che ci scrive il nome della mappa)
function arenaproject:recording/actions/new
data modify storage arenaproject:match_recorder actual_match.type set from storage nevlobby:outbox request.mode

# Piazzamento della mappa
function arenaproject:match/map_editor/place_map with storage arenaproject:map_data/1v1 temporary
