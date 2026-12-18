#################################################################
## Chiamata da cactus_shield/press || cactus_shield/tick       ##
## (durata finita)                                             ##
## Esecutore e posizione: il caster                            ##
## Le spine partono in tutte le direzioni: i nemici nel raggio ##
## (range) subiscono i danni accumulati                        ##
#################################################################

# Fonte del danno: il marker dell'abilità, al centro del corpo
tag @s add cactus_shield.current
execute as @e[type=marker,tag=cactus_shield.marker] if score @s ap.ID = @a[tag=cactus_shield.current,limit=1] ap.ID run tag @s add cactus_shield.source
execute store result entity @e[type=marker,tag=cactus_shield.source,limit=1] data.power int 1 run scoreboard players get @s ap.cactus.spines
tp @e[type=marker,tag=cactus_shield.source,limit=1] ~ ~1 ~

# Spine in volo, fiore via
execute as @e[type=block_display,tag=cactus_shield.part,tag=!cactus_shield.flying] if score @s ap.ID = @a[tag=cactus_shield.current,limit=1] ap.ID run function arenaproject:skills/list/ultimate/cactus_shield/launch
tag @s remove cactus_shield.current

# Feedback
playsound entity.arrow.shoot player @a ~ ~ ~ 2 0.6
playsound enchant.thorns.hit player @a ~ ~ ~ 2 0.8
playsound entity.breeze.wind_burst player @a ~ ~ ~ 1 1.3
particle block{block_state:"minecraft:cactus"} ~ ~1 ~ 2 0.6 2 0 120 force
particle cherry_leaves ~ ~2 ~ 1 0.5 1 0 25 force

# Scudo finito prima dei danni
function arenaproject:skills/list/ultimate/cactus_shield/stop

# Danni
execute as @e[type=marker,tag=cactus_shield.source,limit=1] at @s run function arenaproject:skills/auxiliary/targeting/search_damage with entity @s data
kill @e[type=marker,tag=cactus_shield.source]
