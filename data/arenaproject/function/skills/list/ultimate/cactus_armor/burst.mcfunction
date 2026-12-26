#################################################################
## Chiamata da cactus_armor/press || cactus_armor/tick         ##
## (durata finita)                                             ##
## Esecutore e posizione: il caster                            ##
## Le spine partono in tutte le direzioni: i nemici nel raggio ##
## (range) subiscono i danni accumulati                        ##
#################################################################

# Fonte del danno: il marker dell'abilità, al centro del corpo
tag @s add cactus_armor.current
execute as @e[type=marker,tag=cactus_armor.marker] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID run tag @s add cactus_armor.source
execute store result entity @e[type=marker,tag=cactus_armor.source,limit=1] data.power int 1 run scoreboard players get @s ap.cactus.spines
tp @e[type=marker,tag=cactus_armor.source,limit=1] ~ ~1 ~

# Via i cactus, partono le spine
execute as @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID run kill @s
execute store result storage arenaproject:game_memory cactus.length float 0.01 run compute entity @s integer arenaproject:skills/cactus_armor/length
function arenaproject:skills/list/ultimate/cactus_armor/volley with storage arenaproject:game_memory cactus
data remove storage arenaproject:game_memory cactus
tag @s remove cactus_armor.current

# Feedback
playsound entity.arrow.shoot player @a ~ ~ ~ 2 0.6
playsound enchant.thorns.hit player @a ~ ~ ~ 2 0.8
playsound entity.breeze.wind_burst player @a ~ ~ ~ 1 1.3
particle block{block_state:"minecraft:cactus"} ~ ~1 ~ 2 0.6 2 0 120 force
execute rotated ~ 0 run particle block{block_state:"minecraft:cactus"} ^0.78 ^1.5 ^-0.6 0.15 0.25 0.15 0 25 force
execute rotated ~ 0 run particle cherry_leaves ^0.78 ^2 ^-0.6 0.3 0.2 0.3 0 10 force
execute rotated ~ 0 run particle block{block_state:"minecraft:cactus"} ^-0.78 ^1.5 ^-0.6 0.15 0.25 0.15 0 25 force
execute rotated ~ 0 run particle cherry_leaves ^-0.78 ^2 ^-0.6 0.3 0.2 0.3 0 10 force

# Armatura finita prima dei danni
function arenaproject:skills/list/ultimate/cactus_armor/stop

# Danni
execute as @e[type=marker,tag=cactus_armor.source,limit=1] at @s run function arenaproject:skills/auxiliary/targeting/search_damage with entity @s data
kill @e[type=marker,tag=cactus_armor.source]
