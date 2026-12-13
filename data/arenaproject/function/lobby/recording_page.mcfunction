##########################################################
## Chiamata da nevlobby:records/call_page (API          ##
## recording_page)                                      ##
## Esecutore: il giocatore                              ##
## Legge: nevlobby:outbox record (voce dell'archivio:   ##
## id, name, detail = record di Arena) e lo score       ##
## nevlobby.rec (pagina, 10 = apertura)                 ##
## Mostra la pagina di dettaglio della partita          ##
##########################################################

data modify storage arenaproject:recording_view match set from storage nevlobby:outbox record.detail
function arenaproject:recording/dialog/title with storage nevlobby:outbox record
function arenaproject:recording/dialog/route
function arenaproject:recording/dialog/clean
