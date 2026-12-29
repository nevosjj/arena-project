##################################################################################
## Chiamata da arenaproject:skills/list/support/power_song/tick, 6 tick di fila ##
## Esecutore e posizione: il giocatore che suona                                ##
## Un cerchio di note che si allarga di 0,6 blocchi a tick. All'attivazione     ##
## (primo secondo) ogni nota ha il suo colore, poi uno solo a ondata,           ##
## diverso ogni volta (provider skills/power_song/hue: settimi del giro         ##
## dei colori, a salti di 3)                                                    ##
##################################################################################

execute store result storage arenaproject:game_memory song_wave.r float 0.6 run scoreboard players get @s ap.melody.song
execute store result storage arenaproject:game_memory song_wave.c float 0.142857 run compute entity @s integer arenaproject:skills/power_song/hue

execute if entity @s[tag=!power_song.opened] run function arenaproject:skills/list/support/power_song/wave/rainbow with storage arenaproject:game_memory song_wave
execute if entity @s[tag=power_song.opened] run function arenaproject:skills/list/support/power_song/wave/ring with storage arenaproject:game_memory song_wave
data remove storage arenaproject:game_memory song_wave
