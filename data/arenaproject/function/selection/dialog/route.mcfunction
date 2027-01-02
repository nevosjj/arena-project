####################################################################
## Chiamata da arenaproject:selection/dialog/nav                  ##
## Esecutore: il giocatore                                        ##
## Smista il codice di ap.selection.nav (vedi docs/selection.txt) ##
## Ogni ramo risponde con un dialog o con                         ##
## dialog/release, così il client non resta in attesa             ##
####################################################################

# Fuori dalla selezione: libera il client
execute unless entity @s[tag=selecting] run return run function arenaproject:selection/dialog/release

# Hub, Casuale dall'Hub, Chiudi
execute if score @s ap.selection.nav matches 1 run return run function arenaproject:selection/dialog/pages/hub
execute if score @s ap.selection.nav matches 6 run return run function arenaproject:selection/dialog/random/all
execute if score @s ap.selection.nav matches 7 run return run function arenaproject:selection/dialog/close

# Pagina del tipo, Casuale del tipo, dettaglio abilità, conferma, dettagli dei testi nuovi
execute if score @s ap.selection.nav matches 2..5 run return run function arenaproject:selection/dialog/route/type
execute if score @s ap.selection.nav matches 11..14 run return run function arenaproject:selection/dialog/route/random
execute if score @s ap.selection.nav matches 100..499 run return run function arenaproject:selection/dialog/route/ability
execute if score @s ap.selection.nav matches 1100..1499 run return run function arenaproject:selection/dialog/route/confirm
execute if score @s ap.selection.nav matches 2100..2499 run return run function arenaproject:selection/dialog/route/details

# Codice sconosciuto
function arenaproject:selection/dialog/release
