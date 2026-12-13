##########################################################
## Chiamata da arenaproject:match/events/low_timer      ##
## Fine della selezione: chiude i dialog aperti         ##
## (anche chi aspetta una risposta), toglie selecting,  ##
## disabilita il trigger, rimuove gli NPC e pulisce     ##
## gli storage della selezione                          ##
##########################################################

execute as @a[tag=selecting] run function arenaproject:selection/dialog/release
tag @a remove selecting
scoreboard players reset @a ap.selection.nav
function arenaproject:selection/npc/remove
function arenaproject:selection/phase/clean
