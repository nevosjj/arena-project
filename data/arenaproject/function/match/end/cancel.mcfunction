##############################################################
## Chiamata da arenaproject:admin/main/cancel_match ||      ##
## arenaproject:lobby/on_leave                              ##
## Chiude la partita in qualsiasi fase senza vincitore      ##
## e senza registrarla, poi la fine partita della           ##
## lobby (arenaproject:match/end/teleport). Il messaggio ai ##
## giocatori lo dà chi la chiama, prima                     ##
##############################################################

## FASI IN CORSO
# Overtime
function arenaproject:match/overtime/stop

# Potenziamenti
function arenaproject:powerup/logic/clean

# Stopwatch non gestiti da arenaproject:match/end/cleanup
stopwatch remove arenaproject:match/first_timer
stopwatch remove arenaproject:map/opening
stopwatch remove arenaproject:match/win_break
stopwatch remove arenaproject:match/stand

# Presentazione sullo stand (testi, orologio, danni bloccati); lo stand lo toglie close
function arenaproject:match/intro/stop

# Bossbar (selezione / apertura cancelli)
bossbar remove arenaproject:match/timer

# Timer della morte (altrimenti chiama check_life) e giustiziamenti
function arenaproject:animation/deaths/general/clean


## CHIUSURA
# Pulizia (come a fine partita, ma senza arenaproject:recording/actions/start_recording). Anche se non è rimasto nessuno
function arenaproject:match/end/cleanup
function arenaproject:match/end/reset_scores

# Fine partita per la lobby (mappa, ritorno)
function arenaproject:match/end/teleport
