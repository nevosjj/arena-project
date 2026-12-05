##########################################################
## Chiamata da match:events/low_timer                   ##
## Fine della selezione: chiude i dialog aperti         ##
## (anche chi aspetta una risposta), toglie selecting,  ##
## disabilita il trigger e rimuove gli NPC              ##
##########################################################

dialog clear @a[tag=selecting]
tag @a remove selecting
scoreboard players reset @a selection.nav
function selection:npc/remove
