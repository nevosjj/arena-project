###################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/fly ##
## Esecutore: l'evocazione | Posizione: dov'era prima del tick   ##
## Fine del salto: via l'item, niente più colpo, prossimo salto  ##
## fra jumpInterval tick. I figli appena lanciati prendono       ##
## vita qui: da ora si possono colpire (tag player_summon)       ##
###################################################################

# Tutti gli item con lo stesso collegamento (niente item orfani)
execute as @e[type=item,tag=broodmother.carrier] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run function arenaproject:summon/kill
tag @s remove broodmother.flying
tag @s remove broodmother.armed
scoreboard players reset @s ap.counter.ultimate2
execute store result score @s ap.counter.ultimate run data get entity @s data.jumpInterval

# Feedback sonoro
execute at @s run playsound entity.spider.step hostile @a ~ ~ ~ 1 0.8

# Figli: fine del lancio
execute if entity @s[tag=broodmother.launch] run function arenaproject:skills/list/ultimate/broodmother/alive
