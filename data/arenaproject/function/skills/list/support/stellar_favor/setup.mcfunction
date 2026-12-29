###########################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/init       ##
## Esecutore e posizione: il caster                                      ##
## Macro: data del marker (ID, count, power, meleePower, heal, duration, ##
## name, playerName)                                                     ##
## ap.counter.support  -> stelle rimaste                                 ##
## ap.duration.support -> tick rimasti                                   ##
## game_memory players[].stellar -> dati della cura (li toglie end, o    ##
## arenaproject:match/clean/macro_tags)                                  ##
###########################################################################

tag @s add stellar_favor.active
$scoreboard players set @s ap.counter.support $(count)
$scoreboard players set @s ap.duration.support $(duration)

# Difese (applicate da arenaproject:health/types/ability_damage e melee_damage)
$scoreboard players set @s ap.stat.ability_defense $(power)
$scoreboard players set @s ap.stat.melee_defense $(meleePower)

# Cura per stella
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].stellar set value {heal:$(heal),name:"$(name)",playerName:"$(playerName)"}

# Stelle e linee: numero qualsiasi, angoli e misure si calcolano da count
$data modify storage arenaproject:game_memory stellar_ring set value {ID:$(ID),i:0,count:$(count)}
data modify storage arenaproject:game_memory stellar_ring.step set compute default integer arenaproject:skills/stellar_favor/step
data modify storage arenaproject:game_memory stellar_ring.reach set compute default float arenaproject:skills/stellar_favor/line_reach
data modify storage arenaproject:game_memory stellar_ring.length set compute default float arenaproject:skills/stellar_favor/line_length
data modify storage arenaproject:game_memory stellar_ring.start set compute default float arenaproject:skills/stellar_favor/line_start
scoreboard players operation @s ap.temp = @s ap.counter.support
function arenaproject:skills/list/support/stellar_favor/star/ring
scoreboard players reset @s ap.temp
data remove storage arenaproject:game_memory stellar_ring

# Feedback: un accordo di campanelle che si apre
playsound block.amethyst_block.resonate player @a ~ ~ ~ 2 1.2
playsound entity.illusioner.mirror_move player @a ~ ~ ~ 0.4 1.5
playsound block.note_block.chime player @a ~ ~ ~ 1 1
playsound block.note_block.chime player @a ~ ~ ~ 1 1.5
particle end_rod ~ ~0.8 ~ 0.3 0.4 0.3 0.04 10 force
