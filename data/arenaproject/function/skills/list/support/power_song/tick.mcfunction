###################################################################
## Chiamata da arenaproject:tick/skills                          ##
## Esecutore e posizione: il giocatore che suona                 ##
## Durata, musica e ondate di note. A fine durata, o alla morte, ##
## finisce (lo Stordimento la ferma da effects/stun/apply)       ##
###################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/support/power_song/end
execute if score @s ap.duration.support matches ..0 run return run function arenaproject:skills/list/support/power_song/end
scoreboard players remove @s ap.duration.support 1

# Musica: ogni 20 tick cambia melodia
scoreboard players add @s ap.melody.song 1
execute if score @s ap.melody.song matches 21.. run function arenaproject:skills/list/support/power_song/next
function arenaproject:skills/list/support/power_song/play

# Ondata di note, nei primi 6 tick di ogni melodia
execute if score @s ap.melody.song matches ..6 run function arenaproject:skills/list/support/power_song/wave/draw
