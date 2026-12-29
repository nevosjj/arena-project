####################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/end ##
## Macro: ID del caster                                           ##
## Le stelle rimaste si spengono, i dati della cura spariscono    ##
####################################################################

$execute as @e[type=item_display,tag=stellar_favor.star,scores={ap.ID=$(ID)}] at @s run function arenaproject:skills/list/support/stellar_favor/star/fade
$execute as @e[tag=stellar_favor.part,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/support/stellar_favor/star/remove
$data remove storage arenaproject:game_memory players[{ID:$(ID)}].stellar
