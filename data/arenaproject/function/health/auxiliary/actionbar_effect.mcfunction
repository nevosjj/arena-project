#################################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_effects ##
## Esecutore: un giocatore della partita                       ##
## Macro: objective (durata in tick), atlas e sprite (icona),  ##
## color (secondi)                                             ##
## Secondi rimasti arrotondati per difetto, poi la parte       ##
## dell'effetto in game_memory bar.effects                     ##
#################################################################

$execute store result storage arenaproject:game_memory bar.effect.ticks int 1 run scoreboard players get @s $(objective)
execute store result storage arenaproject:game_memory bar.effect.seconds int 1 run compute default integer arenaproject:health/bar/effect_seconds
$data modify storage arenaproject:game_memory bar.effect merge value {atlas:"$(atlas)",sprite:"$(sprite)",color:"$(color)"}

function arenaproject:health/auxiliary/actionbar_effect_part with storage arenaproject:game_memory bar.effect
data remove storage arenaproject:game_memory bar.effect
