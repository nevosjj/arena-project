#####################################################################
## Chiamata da arenaproject:skills/list/offensive/squid_ink/source ##
## Esecutore, posizione e rotazione: il caster                     ##
## Macro: data dell'abilità (ID, interval)                         ##
## Un proiettile dalla bocca: sacca d'inchiostro, o luminosa se    ##
## l'inchiostro è arcobaleno (danno puro, colore a caso)           ##
#####################################################################

$scoreboard players set @s ap.counter.offensive $(interval)

# Proiettile, con i dati dell'abilità
execute anchored eyes positioned ^ ^ ^ positioned ~ ~-0.25 ~ run summon item ~ ~ ~ {PickupDelay:32767,Invulnerable:1b,Tags:["projectile","squid_ink.projectile","squid_ink.new"],Item:{id:"minecraft:ink_sac",count:1}}
$data modify entity @e[type=item,tag=squid_ink.new,distance=..4,limit=1] data set from storage arenaproject:game_memory players[{ID:$(ID)}].ink
data modify entity @e[type=item,tag=squid_ink.new,distance=..4,limit=1] data.color set value [0.03f,0.03f,0.05f]

# Arcobaleno
execute if entity @s[tag=squid_ink.rainbow] as @e[type=item,tag=squid_ink.new,distance=..4,limit=1] run function arenaproject:skills/list/offensive/squid_ink/rainbow_shot

# Deviazione casuale (spread, come i biscotti) e movimento, dalla rotazione del caster
execute as @e[type=item,tag=squid_ink.new,distance=..4,limit=1] run function arenaproject:skills/list/offensive/cookie_blaster/offset with entity @s data
execute as @e[type=item,tag=squid_ink.new,distance=..4,limit=1] positioned as @s run function arenaproject:skills/list/offensive/squid_ink/aim with storage arenaproject:game_memory cookieTemp
data remove storage arenaproject:game_memory cookieTemp
tag @e[type=item,tag=squid_ink.new,distance=..4] remove squid_ink.new

# Feedback
playsound block.bubble_column.bubble_pop player @a ~ ~ ~ 2 0
execute if entity @s[tag=squid_ink.rainbow] run playsound entity.sniffer.drop_seed player @a ~ ~ ~ 2 1
