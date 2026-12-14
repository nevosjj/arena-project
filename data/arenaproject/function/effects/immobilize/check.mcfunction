#########################################################
## Chiamata da arenaproject:skills/activations/types/* ##
## Esecutore: un giocatore immobilizzato che usa       ##
## un'abilità                                          ##
## Storage: game_memory movement_check (skillTYPE_txt) ##
## return 1 se l'abilità è di movimento e va bloccata, ##
## altrimenti fail                                     ##
#########################################################

execute store result storage arenaproject:game_memory movement_check.ID int 1 run scoreboard players get @s ap.ID
return run function arenaproject:effects/immobilize/block with storage arenaproject:game_memory movement_check
