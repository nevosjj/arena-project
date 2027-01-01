#############################################################################
## Chiamata da arenaproject:skills/auxiliary/range_preview/step            ##
## Esecutore: il giocatore | Posizione: il punto del percorso che aggancia ##
## Il bersaglio è il nemico più vicino a questo punto                      ##
#############################################################################

tag @s add range_preview.locked
scoreboard players set @s ap.preview.memory 5

# Bersaglio nuovo: il suono riparte
scoreboard players operation @s ap.temp = @a[tag=range_preview.enemy,sort=nearest,limit=1] ap.ID
execute unless score @s ap.preview.target = @s ap.temp run scoreboard players set @s ap.preview.lock 0
scoreboard players operation @s ap.preview.target = @s ap.temp

# Doppio tic che sale, solo per lui
scoreboard players add @s ap.preview.lock 1
execute if score @s ap.preview.lock matches 1 at @s run playsound block.note_block.bit ui @s ~ ~ ~ 1 1.335
execute if score @s ap.preview.lock matches 3 at @s run playsound block.note_block.bit ui @s ~ ~ ~ 1 2

# Cerchio che gira ai piedi del bersaglio
scoreboard players add @s ap.preview.spin 9
execute if score @s ap.preview.spin matches 45.. run scoreboard players set @s ap.preview.spin 0
execute store result storage arenaproject:game_memory range_preview.spin int 1 run scoreboard players get @s ap.preview.spin
execute at @a[tag=range_preview.enemy,sort=nearest,limit=1] run function arenaproject:skills/auxiliary/range_preview/circle with storage arenaproject:game_memory range_preview
data remove storage arenaproject:game_memory range_preview

# Pulizia
tag @a[tag=range_preview.enemy] remove range_preview.enemy
scoreboard players reset #preview ap.teamID

return 1
