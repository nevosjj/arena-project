#######################################################
## Chiamata da arenaproject:tick/skills              ##
## Esecutore: l'evocazione | Macro: i suoi data      ##
## Posizione: il centro del dispenser (hitbox + 0.3) ##
#######################################################

# Fine durata
execute if score @s ap.duration.support matches ..0 run return run function arenaproject:skills/list/support/regen_dispenser/end with entity @s data
scoreboard players remove @s ap.duration.support 1

# Oscillazione (giù a 20, su a 40, ciclo di 40 tick)
scoreboard players add @s ap.counter.support2 1
execute if score @s ap.counter.support2 matches 20 run function arenaproject:skills/list/support/regen_dispenser/bob {y:-0.45f,blade:-0.535f}
execute if score @s ap.counter.support2 matches 40.. run function arenaproject:skills/list/support/regen_dispenser/bob {y:-0.15f,blade:-0.235f}
execute if score @s ap.counter.support2 matches 40.. run scoreboard players set @s ap.counter.support2 0

# Mira continua: il visual guarda l'alleato più vicino entro range
# (l'evocazione si marca con un tag per confrontare la squadra, niente fakeplayer)
tag @s add regen_dispenser.self
$execute positioned ~ ~-1 ~ as @a[tag=in_game,gamemode=!spectator,distance=..$(range)] if score @s ap.teamID = @e[type=interaction,tag=regen_dispenser.self,distance=..1,limit=1] ap.teamID run tag @s add regen_dispenser.aim
tag @s remove regen_dispenser.self
# Il dispenser (facing:north) va ruotato con yaw +180 e pitch invertito rispetto alla mira:
# è esattamente la direzione inversa, dal busto del bersaglio (piedi + 1) verso il dispenser.
# Mirare al busto (stessa altezza del dispenser) evita inclinazioni enormi da vicino.
execute as @e[type=block_display,tag=regen_dispenser.visual,distance=..0.1,limit=1] \
    at @a[tag=regen_dispenser.aim,sort=nearest,limit=1] positioned ~ ~1 ~ facing entity @s feet run rotate @s ~ ~
tag @a[tag=regen_dispenser.aim] remove regen_dispenser.aim

# Elica: ritmo dato da periodic_tick sul visual
execute as @e[type=block_display,tag=regen_dispenser.visual,distance=..0.1,limit=1] \
    if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":5}} \
    run function arenaproject:skills/list/support/regen_dispenser/propeller

# Cerchio di bersagliamento (solo alleati)
execute as @e[type=marker,tag=regen_dispenser.range,distance=..0.1,limit=1] at @s run function arenaproject:skills/list/support/regen_dispenser/range with entity @s data

# Sparo: prima scala, a 0 spara (spari ogni delay tick, l'ultimo a fine durata; senza bersaglio resta in attesa)
# A round finito non spara più
execute if data storage arenaproject:game_memory round{ended:1b} run return 0
scoreboard players remove @s ap.counter.support 1
execute if score @s ap.counter.support matches ..0 run function arenaproject:skills/list/support/regen_dispenser/shoot with entity @s data
