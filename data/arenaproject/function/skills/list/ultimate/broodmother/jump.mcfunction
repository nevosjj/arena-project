####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/rest ##
## Esecutore e posizione: l'evocazione a terra                    ##
## Salto: un item (tag projectile, respinto dal Tornado) parte    ##
## con il moto calcolato per atterrare dove si trova il           ##
## bersaglio adesso (broodmother/arc). Nessun nemico: riprova     ##
## fra mezzo secondo                                              ##
####################################################################

execute unless function arenaproject:skills/list/ultimate/broodmother/aim run return run scoreboard players set @s ap.counter.ultimate 10

# Item del salto
summon item ~ ~0.05 ~ {PickupDelay:32767,Invulnerable:1b,Age:-32768s,Tags:["summon.part","projectile","broodmother.carrier","broodmother.new_item"],Item:{id:"minecraft:string",count:1,components:{"minecraft:item_model":"minecraft:air"}}}
execute as @e[type=item,tag=broodmother.new_item,distance=..1,limit=1] at @s facing entity @a[tag=broodmother.aim,limit=1] feet rotated ~ 0 run function arenaproject:skills/list/ultimate/broodmother/arc
tag @a[tag=broodmother.aim] remove broodmother.aim

# Stato: in volo, può colpire una volta
tag @s add broodmother.flying
tag @s add broodmother.armed
scoreboard players set @s ap.counter.ultimate2 0

# Feedback sonoro
playsound minecraft:entity.player.attack.sweep voice @a ~ ~ ~ 2 1.6
execute if entity @s[tag=broodmother.mother] run playsound entity.spider.ambient hostile @a ~ ~ ~ 1.5 0.7
execute if entity @s[tag=broodmother.child] run playsound entity.spider.ambient hostile @a ~ ~ ~ 1 1.7
