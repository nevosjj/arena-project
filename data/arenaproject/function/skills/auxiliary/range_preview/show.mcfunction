#####################################################################
## Chiamata da arenaproject:skills/auxiliary/range_preview/check   ##
## Esecutore e posizione: il giocatore | Macro: type               ##
## Anteprima dell'aggancio, visibile solo a lui: linea grigia fino ##
## a fine gittata, o verde fino al nemico agganciabile, con un     ##
## cerchio ai suoi piedi e un doppio tic. Stesso percorso di       ##
## arenaproject:skills/activations/trigger/raycast: se cambia lì,  ##
## va cambiato anche qui                                           ##
## ap.preview.phase  -> scorrimento dei puntini (0-2)              ##
## ap.preview.dot    -> passi al prossimo puntino                  ##
## ap.preview.target -> ap.ID del nemico agganciato                ##
## ap.preview.lock   -> tick di aggancio (suono)                   ##
## ap.preview.memory -> tick prima di dimenticare il bersaglio     ##
## ap.preview.spin   -> angolo del cerchio                         ##
#####################################################################

# Passi da mezzo blocco
$scoreboard players operation @s ap.temp = @s ap.condition_range.$(type)
scoreboard players operation @s ap.temp += @s ap.temp

# I puntini avanzano di un passo a tick
scoreboard players add @s ap.preview.phase 1
execute if score @s ap.preview.phase matches 3.. run scoreboard players set @s ap.preview.phase 0
scoreboard players operation @s ap.preview.dot = @s ap.preview.phase

# Percorso: ritorna 1 se aggancia un nemico. #preview: la sua squadra, da confrontare con i vicini
scoreboard players operation #preview ap.teamID = @s ap.teamID
execute positioned ~ ~1.25 ~ if function arenaproject:skills/auxiliary/range_preview/step run return 1

# Nessuno: il bersaglio si dimentica dopo 5 tick (niente suoni a raffica sul bordo)
tag @s remove range_preview.locked
scoreboard players remove @s ap.preview.memory 1
execute if score @s ap.preview.memory matches ..0 run scoreboard players reset @s ap.preview.target
