##########################################################
## Chiamata da arenaproject:root/ticks/main             ##
## Esecutore: un giocatore con ap.recent_damage >= 1    ##
## Contatore dei danni recenti: si azzera dopo          ##
## ap.pref.recent_ticks tick senza danni (impostazione  ##
## del giocatore, 1-10 secondi)                         ##
##########################################################

# Aumento
scoreboard players add @s ap.recent_damage.timer 1

# Tempo scaduto: azzeramento e actionbar subito aggiornata
execute if score @s ap.recent_damage.timer < @s ap.pref.recent_ticks run return 0
function arenaproject:health/auxiliary/reset_rdmg
function arenaproject:health/auxiliary/actionbar
