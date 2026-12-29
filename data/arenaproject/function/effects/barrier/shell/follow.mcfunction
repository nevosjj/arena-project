##########################################################
## Chiamata da arenaproject:effects/barrier/tick        ##
## Esecutore e posizione: il giocatore | Macro: ID      ##
## Guscio sul giocatore, luci che si spengono, apertura ##
##########################################################

$tp @e[tag=barrier.part,scores={ap.ID=$(ID)}] ~ ~ ~

# Pareti accese nel tick prima: si spengono piano
$execute as @e[type=text_display,tag=barrier.lit,scores={ap.ID=$(ID)}] run function arenaproject:effects/barrier/shell/fade

# Appena nato: aspetta un tick (il client deve prima vederlo minuscolo), poi si apre
$execute as @e[type=item_display,tag=barrier.glass,tag=!barrier.seed,tag=!barrier.opened,scores={ap.ID=$(ID)}] run function arenaproject:effects/barrier/shell/open with entity @s data
$tag @e[type=item_display,tag=barrier.seed,scores={ap.ID=$(ID)}] remove barrier.seed
