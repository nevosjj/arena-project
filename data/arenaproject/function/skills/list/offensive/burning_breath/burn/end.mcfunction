################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/burn/tick || ##
## arenaproject:skills/auxiliary/remove_debuff ||                             ##
## arenaproject:match/clean/skill_state                                       ##
## Esecutore: il giocatore                                                    ##
## Non aggiorna l'actionbar: skill_state gira anche a partita finita          ##
################################################################################

scoreboard players reset @s ap.burning_breath.time
scoreboard players reset @s ap.burning_breath.cut
