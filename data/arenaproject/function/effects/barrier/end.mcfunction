############################################################
## Chiamata da arenaproject:effects/barrier/tick ||       ##
## arenaproject:effects/barrier/absorb ||                 ##
## arenaproject:match/round/pause || phoenix_egg/reset    ##
## Esecutore: il giocatore                                ##
## La barriera va in frantumi: finiti gli HP o la durata, ##
## alla morte, a fine round. Niente se non ce l'ha        ##
## Non aggiorna l'actionbar                               ##
############################################################

execute unless score @s ap.effect.barrier matches 0.. run return 0

execute at @s run function arenaproject:effects/barrier/shell/shatter
function arenaproject:effects/barrier/clear
