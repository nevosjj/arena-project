####################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/hit   ##
## Esecutore: il marker | Posizione: la vittima (damage.victim)   ##
## Rotazione: la direzione del volo | Macro: i suoi data (bounce) ##
## Il marker diventa il volo e segue la vittima. Punteggi:        ##
## ap.temp  -> tick dall'inizio (dall'impatto, dopo l'impatto)    ##
## ap.temp2 -> tick senza avanzare | poi passi di splat/ray       ##
## ap.temp3 -> avanzamento nel tick (millesimi di blocco)         ##
####################################################################

tag @s remove slime_punch.this
tag @s add slime_punch.flight
tp @s ~ ~ ~ ~ ~
scoreboard players set @s ap.temp 0
scoreboard players set @s ap.temp2 0
execute store result entity @s data.victim int 1 run scoreboard players get @a[tag=damage.victim,limit=1] ap.ID

# Rimbalzo: muri, e un saltello a terra. Lo toglie flight/land
attribute @a[tag=damage.victim,limit=1] minecraft:bounciness modifier remove arenaproject:slime_punch/bounce
$attribute @a[tag=damage.victim,limit=1] minecraft:bounciness modifier add arenaproject:slime_punch/bounce $(bounce) add_value

# Feedback
playsound entity.slime.attack player @a ~ ~ ~ 2 0.6
playsound item.mace.smash_air player @a ~ ~ ~ 1 1.4
particle item_slime ~ ~1 ~ 0.3 0.4 0.3 0 25 force
particle cloud ~ ~1 ~ 0.2 0.3 0.2 0.1 10 force
