################################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/cast || preview  ##
## Esecutore: il marker "shadow.recursion" (lancio) o il giocatore (preview)  ##
## Posizione: i piedi di partenza | Rotazione: lo sguardo                     ##
## Score ap.raycast = passi, già impostato da chi chiama                      ##
## Lancio e anteprima fanno lo stesso percorso: si cambia qui e in travel     ##
################################################################################

# Mezzo gradino (scale, lastre): per i controlli i piedi sono già dentro un blocco,
# quindi si parte dalla cima del gradino
execute if function arenaproject:skills/auxiliary/hitbox_check align y positioned ~ ~1 ~ unless function arenaproject:skills/auxiliary/hitbox_check run return run function arenaproject:skills/list/utility/end_teleport/travel

function arenaproject:skills/list/utility/end_teleport/travel
