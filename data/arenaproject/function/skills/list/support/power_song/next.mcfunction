################################################################################
## Chiamata da arenaproject:skills/list/support/power_song/tick, ogni 20 tick ##
## Esecutore e posizione: il giocatore che suona                              ##
## Un colpo secco, poi una melodia a caso tra le altre due:                   ##
## mai la stessa due volte di fila.                                           ##
## power_song.opened: la prima melodia è passata (ondate, wave/draw)          ##
################################################################################

scoreboard players set @s ap.melody.song 1
tag @s add power_song.opened
execute store result score @s ap.counter.support run compute entity @s integer arenaproject:skills/power_song/next
function arenaproject:skills/list/support/power_song/accent
