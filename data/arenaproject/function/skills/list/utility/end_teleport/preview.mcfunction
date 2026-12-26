####################################################################
## Chiamata da                                                    ##
## arenaproject:skills/auxiliary/destination_preview/call         ##
## Esecutore, posizione e rotazione: il giocatore                 ##
## Anteprima dell'arrivo: stesso percorso del lancio, senza       ##
## spostare nessuno                                               ##
####################################################################

# Gittata in terzi di blocco, come in cast
execute store result score @s ap.raycast run data get storage arenaproject:ability_data/utility skills[{meta:{abilityName:"end_teleport"}}].technical.range 3

function arenaproject:skills/list/utility/end_teleport/path
