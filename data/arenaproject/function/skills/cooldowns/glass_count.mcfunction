##########################################################
## Chiamata da arenaproject:skills/cooldowns/glass      ##
## Esecutore: il giocatore                              ##
## Macro: arenaproject:game_memory glass (slot,         ##
## count)                                               ##
## Quantità della copia del vetro in enderchest.1<slot> ##
##########################################################

$item modify entity @s enderchest.1$(slot) {type:"minecraft:set_count",count:$(count)}
