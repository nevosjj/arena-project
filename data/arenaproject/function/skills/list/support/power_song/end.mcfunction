##################################################################
## Chiamata da power_song/tick (durata finita, morte) ||        ##
## arenaproject:effects/stun/apply || phoenix_egg/reset         ##
## Esecutore: il caster                                         ##
## Unica fine della Canzone del Potere (a fine round ci pensa   ##
## arenaproject:match/clean/skill_state). La barriera resta:    ##
## è un effetto a parte, con la sua durata, già pagato con l'XP ##
##################################################################

# Ricarica
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"support",hotbarIndex:2}

# Stato
tag @s remove power_song.active
tag @s remove power_song.opened
scoreboard players reset @s ap.counter.support
scoreboard players reset @s ap.duration.support
scoreboard players reset @s ap.melody.song

# Bonus XP, velocità e resistenza della squadra (power_song.other: un alleato che sta ancora suonando la sua)
tag @s add power_song.caster
execute as @a[tag=power_song.active] if score @s ap.teamID = @a[tag=power_song.caster,limit=1] ap.teamID run tag @s add power_song.other
execute as @a[scores={ap.power_song.time=0..}] if score @s ap.teamID = @a[tag=power_song.caster,limit=1] ap.teamID run function arenaproject:skills/list/support/power_song/member/stop
tag @a[tag=power_song.other] remove power_song.other
tag @s remove power_song.caster

# Adrenalina che scende (outro)
scoreboard players set @s ap.melody.song_end 0
