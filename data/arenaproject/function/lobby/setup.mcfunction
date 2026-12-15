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

# Storage abilità
function arenaproject:data/abilities/offensive
function arenaproject:data/abilities/utility
function arenaproject:data/abilities/support
function arenaproject:data/abilities/ultimate

# Storage mappe, modalità, potenziamenti
function arenaproject:data/maps/1v1
function arenaproject:data/modes/1v1
function arenaproject:data/powerups/1v1

# Opzioni della custom: solo i valori cambiati dal master, con gli stessi nomi dei campi della modalità (vedi lobby/register)
execute if data storage nevlobby:outbox request.options run data modify storage arenaproject:match_data/1v1 list.1v1 merge from storage nevlobby:outbox request.options

# Vite x2 (su MC un cuore vale 2.0 hp): lo storage è appena ricaricato, quindi raddoppia una volta sola
execute store result storage arenaproject:match_data/1v1 list.1v1.playerLives float 2.0 run data get storage arenaproject:match_data/1v1 list.1v1.playerLives

# Mappa casuale: indice in arenaproject:map_data/1v1 temporary.mapIndex, poi i dati della mappa nella stessa temporary
execute store result storage arenaproject:map_data/1v1 temporary.mapIndex int 1.0 run random value 0..1
function arenaproject:match/setup/extract_info with storage arenaproject:map_data/1v1 temporary

# Record della partita (prima di arenaproject:map/place, che ci scrive il nome della mappa)
function arenaproject:recording/actions/new
data modify storage arenaproject:match_recorder actual_match.type set from storage nevlobby:outbox request.mode

# La mappa si piazza dopo la presentazione (arenaproject:match/intro/end): lo stand sta nella stessa zona
