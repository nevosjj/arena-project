##########################################################
## Chiamata da admin:main/cancel_match ||               ##
## arenaproject:lobby/on_leave                          ##
## Chiude la partita in qualsiasi fase senza vincitore  ##
## e senza registrarla, poi la fine partita della       ##
## lobby (match:end/teleport). Il messaggio ai          ##
## giocatori lo dà chi la chiama, prima                 ##
##########################################################

## FASI IN CORSO
# Overtime
function match:events/overtime/stop

# Potenziamenti
function match:events/powerup/logic/clean

# Stopwatch non gestiti da match:end/cleanup
stopwatch remove match:first_timer
stopwatch remove match:map_editor/opening
stopwatch remove match:win_break

# Bossbar (selezione / apertura cancelli)
bossbar remove match:timer

# Manichini della morte (altrimenti a fine animazione chiamano check_life)
kill @e[type=mannequin,tag=death_mannequin]


## CHIUSURA
# Pulizia (come a fine partita, ma senza recording:actions/start_recording)
execute as @a[tag=in_game] run function match:end/cleanup
function match:end/reset_scores

# Fine partita per la lobby (mappa, ritorno)
function match:end/teleport
