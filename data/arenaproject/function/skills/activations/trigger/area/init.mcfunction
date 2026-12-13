###############################################################################
## Chiamata da arenaproject:skills/activations/trigger/general/tree          ##
## Esecutore e posizione: il caster                                          ##
## Macro: temporary.condition (skillTYPE_txt, teamID,                        ##
##        skillRange)                                                        ##
## Controlla se c'è almeno un nemico (giocatore) nel raggio.                 ##
## Centro a ~ ~1 ~: lo stesso del marker abilità                             ##
## (arenaproject:skills/activations/flow/marker), così condizione ed effetto ##
## misurano la distanza dallo stesso punto.                                  ##
## Successo: condition resta 1 | Fallimento: condition = 2.                  ##
###############################################################################

# Successo al primo nemico trovato (il caster ha il suo teamID, escluso da sé)
$execute positioned ~ ~1 ~ as @a[tag=in_game,gamemode=!spectator,distance=..$(skillRange)] \
    unless score @s ap.teamID matches $(teamID) run return 1

# Fallimento
$scoreboard players set @s ap.condition.$(skillTYPE_txt) 2
