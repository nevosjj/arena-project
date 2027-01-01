########################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage   ##
## Esecutore e posizione: il bersaglio (giocatore o evocazione)       ##
## Il biscotto si rompe. Il tag cookie.hit dice a cookie_blaster/tick ##
## che ha già finito                                                  ##
########################################################################

# Uccisione del proiettile che ha colpito (la fonte della ricerca)
tag @e[type=item,tag=target.source,limit=1] add cookie.hit
scoreboard players reset @e[type=item,tag=target.source,limit=1]
kill @e[type=item,tag=target.source,limit=1]

# Feedback particellare
particle cloud ~ ~ ~ 0 0 0 0.1 1 force
particle item{item:"minecraft:cookie"} ~ ~ ~ 0.1 0.1 0.1 0.15 15 force

# Feedback sonoro
playsound block.grass.break ambient @a ~ ~ ~ 2 2
playsound block.gravel.break player @a ~ ~ ~ 2 1.3