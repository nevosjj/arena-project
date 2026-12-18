####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore e posizione: l'evocazione in volo                    ##
## Scia durante il lancio dei figli, colpo (una volta per salto,  ##
## solo i salti veri), atterraggio quando il ragno tocca terra    ##
####################################################################

scoreboard players add @s ap.counter.ultimate2 1

# Scia del lancio: blu petrolio che sfuma nel rosso
execute if entity @s[tag=broodmother.launch] run particle dust_color_transition{from_color:[0.000,0.373,0.416],to_color:[0.722,0.051,0.051],scale:1.2} ~ ~0.2 ~ 0.05 0.05 0.05 0 3 force

# Colpo (il primo nemico vicino, anche se non è il bersaglio)
execute if entity @s[tag=broodmother.armed] unless data storage arenaproject:game_memory round{ended:1b} positioned ~ ~-0.4 ~ run function arenaproject:skills/list/ultimate/broodmother/strike with entity @s data

# Atterraggio (dal terzo tick: il ragno parte appoggiato a terra)
execute if score @s ap.counter.ultimate2 matches 3.. if entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,nbt={OnGround:1b}] run function arenaproject:skills/list/ultimate/broodmother/land
