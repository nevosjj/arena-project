######################################################
## Chiamata da arenaproject:effects/poison/tick ||  ##
## arenaproject:skills/auxiliary/remove_debuff ||   ##
## arenaproject:match/clean/skill_state             ##
## Esecutore: il giocatore                          ##
## Non aggiorna l'actionbar: skill_state gira anche ##
## a partita finita                                 ##
######################################################

scoreboard players reset @s ap.effect.poisoned
scoreboard players reset @s ap.effect.poison_source
scoreboard players reset @s ap.effect.poison_next
