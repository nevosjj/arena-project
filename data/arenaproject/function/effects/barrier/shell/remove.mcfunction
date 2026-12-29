################################################
## Chiamata da effects/barrier/clear ||       ##
## effects/barrier/shell/{summon,owner_check} ##
## Macro: ID del giocatore                    ##
################################################

$execute as @e[tag=barrier.part,scores={ap.ID=$(ID)}] run function arenaproject:effects/barrier/shell/drop
