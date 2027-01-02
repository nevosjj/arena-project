############################################################
## Chiamata da arenaproject:tick/main                     ##
## Esecutore: il pannello | Macro: i suoi data (ID)       ##
## Segue gli occhi del giocatore (spinte, cadute, SHIFT). ##
## Sparisce se il giocatore esce o muore: il dialog non   ##
## c'è più. @e e non @a: esclude chi è morto              ##
############################################################

$execute unless entity @e[type=player,tag=in_game,scores={ap.ID=$(ID)}] run return run kill @s

tag @s add selection.panel.this
$execute as @e[type=player,tag=in_game,scores={ap.ID=$(ID)},limit=1] at @s anchored eyes positioned ^ ^ ^ as @e[type=block_display,tag=selection.panel.this,limit=1] run tp @s ~ ~ ~
tag @s remove selection.panel.this
