# Ottieni ID giocatore e dati abilità
scoreboard players operation @s ap.ID = @p ap.ID
execute store result entity @s data.ID int 1.0 run scoreboard players get @s ap.ID

# Applica la cura nella sua posizione con i dati appena acquisiti
execute as @a[limit=1,sort=nearest,distance=..2] at @s run function arenaproject:skills/list/support/bone_shield/end with entity @e[type=marker,limit=1,sort=nearest,tag=bone_shield.ender,distance=..2] data