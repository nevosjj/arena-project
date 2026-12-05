##########################################################
## Chiamata da selection:dialog/confirm                 ##
## || selection:dialog/random/*                         ##
## Esecutore: il giocatore                              ##
## Dopo una scelta: se la selezione è finita (anche per ##
## tutti, via low_timer) chiude, se il giocatore ha     ##
## scelto tutti e 4 i tipi chiude con feedback,         ##
## altrimenti torna all'Hub                             ##
##########################################################

execute unless entity @s[tag=selecting] run return run function selection:dialog/release
execute if entity @s[tag=done_selecting] run return run function selection:dialog/done
function selection:dialog/pages/hub
