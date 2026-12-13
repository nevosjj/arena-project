##########################################################
## Chiamata da match:events/low_timer                   ##
## Fine della selezione: chiude i dialog aperti         ##
## (anche chi aspetta una risposta), toglie selecting,  ##
## disabilita il trigger, rimuove gli NPC e pulisce     ##
## gli storage della selezione                          ##
##########################################################

execute as @a[tag=selecting] run function selection:dialog/release
tag @a remove selecting
scoreboard players reset @a ap.selection.nav
function selection:npc/remove
function selection:phase/clean
