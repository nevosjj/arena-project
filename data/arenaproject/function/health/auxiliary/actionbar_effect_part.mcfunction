################################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_effect ##
## Esecutore: un giocatore della partita                      ##
## Macro: arenaproject:game_memory bar.effect                 ##
## (atlas, sprite, seconds, color)                            ##
## Icona dell'effetto e secondi rimasti                       ##
################################################################

$data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{type:"object",object:"atlas",atlas:"minecraft:$(atlas)",sprite:"$(sprite)"},{text:" "},{text:"$(seconds)",color:"$(color)",shadow_color:-11184811},{text:" "}]}
