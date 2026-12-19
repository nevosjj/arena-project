#################################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_charges ##
## Esecutore: un giocatore della partita                       ##
## Macro: arenaproject:game_memory bar.charges                 ##
## (ID, type, objective, color)                                ##
#################################################################

$data modify storage arenaproject:game_memory bar.effects.extra append value {text:"",extra:[{text:""},{text:" "},{score:{name:"@s",objective:"$(objective)"},color:"$(color)",shadow_color:-11184811},{text:"x ",color:"$(color)",shadow_color:-11184811}]}
$data modify storage arenaproject:game_memory bar.effects.extra[-1].extra[0] set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(type).display.icon
