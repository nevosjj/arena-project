##################################################################
## Chiamata da arenaproject:tick/skills                         ##
## Esecutore e posizione: il marker della morte del ragno madre ##
## Melodia cupa e corta (14 tick), sentita da tutti: basso che  ##
## scende Re, Do, La#, La, poi accordo di Re minore con         ##
## didgeridoo e verso di ragno. ap.counter.ultimate = tick      ##
##################################################################

scoreboard players add @s ap.counter.ultimate 1

# Re
execute if score @s ap.counter.ultimate matches 1 run playsound block.note_block.bass voice @a ~ ~ ~ 1.5 0.794
execute if score @s ap.counter.ultimate matches 1 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1.5 0.794
execute if score @s ap.counter.ultimate matches 1 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.794

# Do, La#, La (ogni 3 tick)
execute if score @s ap.counter.ultimate matches 4 run playsound block.note_block.bass voice @a ~ ~ ~ 1.5 0.707
execute if score @s ap.counter.ultimate matches 4 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.707
execute if score @s ap.counter.ultimate matches 7 run playsound block.note_block.bass voice @a ~ ~ ~ 1.5 0.630
execute if score @s ap.counter.ultimate matches 7 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.630
execute if score @s ap.counter.ultimate matches 10 run playsound block.note_block.bass voice @a ~ ~ ~ 1.5 0.595
execute if score @s ap.counter.ultimate matches 10 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.595

# Re minore: Re, Fa, La, con didgeridoo e ragno
execute if score @s ap.counter.ultimate matches 14 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.794
execute if score @s ap.counter.ultimate matches 14 run playsound block.note_block.harp voice @a ~ ~ ~ 1 0.944
execute if score @s ap.counter.ultimate matches 14 run playsound block.note_block.harp voice @a ~ ~ ~ 1 1.189
execute if score @s ap.counter.ultimate matches 14 run playsound block.note_block.bass voice @a ~ ~ ~ 1.5 0.794
execute if score @s ap.counter.ultimate matches 14 run playsound block.note_block.didgeridoo voice @a ~ ~ ~ 1.5 0.794
execute if score @s ap.counter.ultimate matches 14 run playsound entity.spider.ambient voice @a ~ ~ ~ 1.5 0.5

execute if score @s ap.counter.ultimate matches 14.. run function arenaproject:summon/kill
