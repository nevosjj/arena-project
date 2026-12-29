##############################################################################
## Chiamata da arenaproject:skills/list/support/power_song/init             ##
## Esecutore e posizione: il caster                                         ##
## Macro: data del marker (duration, barrierPerXp, xpSpeed, xpBonus, speed) ##
## ap.duration.support -> tick rimasti della canzone                        ##
## ap.counter.support  -> melodia che suona (1-3, vedi play)                ##
## ap.melody.song      -> tick della melodia (1-20)                         ##
## Tutta l'XP diventa barriera, divisa in parti uguali tra i vivi della     ##
## squadra (anche con 0 XP la canzone parte). Il resto va intero a          ##
## ognuno. Squadre di qualsiasi numero                                      ##
##############################################################################

tag @s add power_song.active
tag @s remove power_song.opened
$scoreboard players set @s ap.duration.support $(duration)
execute store result score @s ap.counter.support run random value 1..3
scoreboard players set @s ap.melody.song 0
scoreboard players reset @s ap.melody.song_end

# Vivi della squadra, caster compreso
tag @s add power_song.caster
execute as @a[tag=in_game,tag=!round.dead] if score @s ap.teamID = @a[tag=power_song.caster,limit=1] ap.teamID run tag @s add power_song.member

# XP spesa e barriera di ognuno (amount)
$data modify storage arenaproject:game_memory song set value {duration:$(duration),barrierPerXp:$(barrierPerXp),xpSpeed:$(xpSpeed),xpBonus:$(xpBonus),speed:$(speed)}
execute store result storage arenaproject:game_memory song.xp int 1 run scoreboard players get @s ap.experience_level
execute store result storage arenaproject:game_memory song.members int 1 if entity @a[tag=power_song.member]
execute store result storage arenaproject:game_memory song.amount int 1 run compute default integer arenaproject:skills/power_song/share
scoreboard players set @s ap.experience_level 0
experience set @s 0 levels

# Barriera, bonus XP, velocità e resistenza al knockback
execute unless data storage arenaproject:game_memory song{amount:0} as @a[tag=power_song.member] at @s run function arenaproject:skills/list/support/power_song/member/shield with storage arenaproject:game_memory song
execute as @a[tag=power_song.member] run function arenaproject:skills/list/support/power_song/member/start with storage arenaproject:game_memory song

# Pulizia
tag @a[tag=power_song.member] remove power_song.member
tag @s remove power_song.caster
data remove storage arenaproject:game_memory song

# Feedback (le note partono da tick)
function arenaproject:skills/list/support/power_song/accent
playsound block.note_block.basedrum voice @a ~ ~ ~ 1 0.5
