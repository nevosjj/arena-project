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
function arenaproject:match/events/overtime/stop

# Potenziamenti
function arenaproject:match/events/powerup/logic/clean

# Stopwatch non gestiti da arenaproject:match/end/cleanup
stopwatch remove arenaproject:match/first_timer
stopwatch remove arenaproject:match/map_editor/opening
stopwatch remove arenaproject:match/win_break

# Bossbar (selezione / apertura cancelli)
bossbar remove arenaproject:match/timer

# Manichini della morte (altrimenti a fine animazione chiamano check_life)
kill @e[type=mannequin,tag=death_mannequin]


## CHIUSURA
# Pulizia (come a fine partita, ma senza arenaproject:recording/actions/start_recording)
execute as @a[tag=in_game] run function arenaproject:match/end/cleanup
function arenaproject:match/end/reset_scores

# Fine partita per la lobby (mappa, ritorno)
function arenaproject:match/end/teleport
