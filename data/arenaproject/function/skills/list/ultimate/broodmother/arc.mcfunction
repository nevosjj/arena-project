########################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/jump     ##
## Esecutore e posizione: l'item del salto appena nato,               ##
## girato verso il bersaglio (tag broodmother.aim), senza pitch       ##
## Fisica degli item: gravità 0.04 prima del passo, poi attrito       ##
## 0.98 su tutti gli assi. In T tick un moto v percorre               ##
## v * S(T) in orizzontale, con S(T) = 50 * (1 - 0.98^T)              ##
## (broodmother/drag_sum). In verticale:                              ##
## vy = (dy + 2T) / S(T) - 1.96                                       ##
## T = 10 + distanza orizzontale / 1.5, fra 12 e 30 tick.             ##
## Punteggi dell'item (tutti in millesimi di blocco):                 ##
## ap.motion.x1, y1, z1   -> partenza                                 ##
## ap.motion.x2, z2       -> direzione (un blocco verso il bersaglio) ##
## ap.temp, temp2, temp3  -> dx, dy, dz fino al bersaglio             ##
## ap.counter.ultimate    -> distanza orizzontale, poi T              ##
## ap.counter.ultimate2   -> S(T)                                     ##
## Provider: arenaproject:skills/broodmother/*                        ##
## Mira imprecisa: fino a jumpOffset millesimi di blocco in più       ##
## o in meno su x e su z (broodmother/offset)                         ##
########################################################################

tag @s remove broodmother.new_item

# Collegamento e dati per il Tornado (squadra e velocità di rimbalzo)
scoreboard players operation @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link
data modify entity @s data set value {motion:8}
execute store result entity @s data.teamID int 1 run scoreboard players get @e[type=interaction,tag=broodmother.current,limit=1] ap.teamID

# Partenza e direzione
execute store result score @s ap.motion.x1 run data get entity @s Pos[0] 1000
execute store result score @s ap.motion.y1 run data get entity @s Pos[1] 1000
execute store result score @s ap.motion.z1 run data get entity @s Pos[2] 1000
tp @s ^ ^ ^1
execute store result score @s ap.motion.x2 run data get entity @s Pos[0] 1000
execute store result score @s ap.motion.z2 run data get entity @s Pos[2] 1000
tp @s ~ ~ ~
scoreboard players operation @s ap.motion.x2 -= @s ap.motion.x1
scoreboard players operation @s ap.motion.z2 -= @s ap.motion.z1

# Distanza fino ai piedi del bersaglio
execute store result score @s ap.temp run data get entity @a[tag=broodmother.aim,limit=1] Pos[0] 1000
execute store result score @s ap.temp2 run data get entity @a[tag=broodmother.aim,limit=1] Pos[1] 1000
execute store result score @s ap.temp3 run data get entity @a[tag=broodmother.aim,limit=1] Pos[2] 1000
scoreboard players operation @s ap.temp -= @s ap.motion.x1
scoreboard players operation @s ap.temp2 -= @s ap.motion.y1
scoreboard players operation @s ap.temp3 -= @s ap.motion.z1

# Imprecisione: fino a jumpOffset millesimi in più o in meno, su x e su z
function arenaproject:skills/list/ultimate/broodmother/offset with entity @e[type=interaction,tag=broodmother.current,limit=1] data

# Tempo di volo T e S(T)
execute store result score @s ap.counter.ultimate run compute entity @s integer arenaproject:skills/broodmother/distance
execute store result score @s ap.counter.ultimate run compute entity @s integer arenaproject:skills/broodmother/flight
execute if score @s ap.counter.ultimate matches ..11 run scoreboard players set @s ap.counter.ultimate 12
execute if score @s ap.counter.ultimate matches 31.. run scoreboard players set @s ap.counter.ultimate 30
execute store result score @s ap.counter.ultimate2 run function arenaproject:skills/list/ultimate/broodmother/drag_sum

# Moto
execute store result entity @s Motion[0] double 0.001 run compute entity @s integer arenaproject:skills/broodmother/vx
execute store result entity @s Motion[1] double 0.001 run compute entity @s integer arenaproject:skills/broodmother/vy
execute store result entity @s Motion[2] double 0.001 run compute entity @s integer arenaproject:skills/broodmother/vz

# Pulizia (resta ap.summon.link)
scoreboard players reset @s ap.motion.x1
scoreboard players reset @s ap.motion.y1
scoreboard players reset @s ap.motion.z1
scoreboard players reset @s ap.motion.x2
scoreboard players reset @s ap.motion.z2
scoreboard players reset @s ap.temp
scoreboard players reset @s ap.temp2
scoreboard players reset @s ap.temp3
scoreboard players reset @s ap.counter.ultimate
scoreboard players reset @s ap.counter.ultimate2
