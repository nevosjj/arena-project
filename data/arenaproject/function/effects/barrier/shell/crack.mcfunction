#################################################################
## Chiamata da arenaproject:effects/barrier/absorb, sotto metà ##
## Macro: ID                                                   ##
## Crepe sul guscio, una volta sola                            ##
#################################################################

$execute as @e[type=item_display,tag=barrier.glass,tag=!barrier.cracked,scores={ap.ID=$(ID)}] at @s run function arenaproject:effects/barrier/shell/crack_start with entity @s data
