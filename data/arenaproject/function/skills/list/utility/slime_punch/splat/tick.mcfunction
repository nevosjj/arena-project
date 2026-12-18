#################################################################
## Chiamata da arenaproject:tick/skills                        ##
## Esecutore: un pezzo dello schizzo (block_display)           ##
## ap.temp: tick di vita. Si apre (3 tick), cola piano, poi si ##
## rimpicciolisce (6 tick) e sparisce                          ##
#################################################################

scoreboard players add @s ap.temp 1
execute if score @s ap.temp matches 2 run function arenaproject:skills/list/utility/slime_punch/splat/shape {shape:"full",ticks:3}
execute if score @s ap.temp matches 6 run function arenaproject:skills/list/utility/slime_punch/splat/shape {shape:"sag",ticks:24}
execute if score @s ap.temp matches 32 run function arenaproject:skills/list/utility/slime_punch/splat/shape {shape:"none",ticks:6}
execute if score @s ap.temp matches 39.. run function arenaproject:skills/list/utility/slime_punch/kill
