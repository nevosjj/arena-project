##################################################################
## Chiamata da arenaproject:skills/list/utility/cow_horde/init  ##
## Esecutore: il marker | Posizione: i piedi del caster         ##
## Rotazione: quella del caster, senza pitch                    ##
## Punteggi del marker (solo durante la nascita):               ##
## ap.temp               -> numero di mucche (count)            ##
## ap.temp2              -> indice della mucca (0..count-1)     ##
## ap.temp3              -> calcoli                             ##
## ap.counter.support    -> calcoli                             ##
## ap.counter.utility    -> distanza tra le mucche (millesimi)  ##
## ap.counter.utility2   -> arretramento della V (millesimi)    ##
## ap.duration.utility   -> distanza dalla punta (millesimi x2) ##
##################################################################

# Direzione (la rotazione del marker è la direzione di marcia)
tp @s ~ ~ ~ ~ 0

# Dati della formazione
execute store result score @s ap.temp run data get entity @s data.count
scoreboard players set @s ap.temp2 0
execute store result score @s ap.counter.utility run data get entity @s data.spacing 1000
execute store result score @s ap.counter.utility2 run data get entity @s data.depth 1000
execute store result score @s ap.duration.utility run data get entity @s data.forward 2000
execute store result storage arenaproject:game_memory cowHorde.yaw float 0.01 run data get entity @s Rotation[0] 100

# Feedback audio (da chi la evoca)
playsound entity.mooshroom.convert player @a ~ ~ ~ 1 1

# Nascita delle mucche
execute at @s run function arenaproject:skills/list/utility/cow_horde/spawn_loop

# Pulizia
data remove storage arenaproject:game_memory cowHorde
scoreboard players reset @s
kill @s
