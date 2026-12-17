####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/tick ##
## Esecutore e posizione: l'evocazione in volo                    ##
## La hitbox va sull'item del salto (con lo stesso                ##
## ap.summon.link). Scia durante il lancio dei figli, colpo       ##
## (una volta per salto, solo i salti veri), atterraggio          ##
## quando l'item tocca terra. Oltre 10 secondi di volo            ##
## (caduto fuori dalla mappa) sparisce                            ##
####################################################################

scoreboard players add @s ap.counter.ultimate2 1

# Item del salto (sparito: atterra dov'è). Cercato senza limite di distanza: dopo il Tornado può allontanarsi
execute as @e[type=item,tag=broodmother.carrier] if score @s ap.summon.link = @e[type=interaction,tag=broodmother.current,limit=1] ap.summon.link run tag @s add broodmother.this_item
execute unless entity @e[type=item,tag=broodmother.this_item] run return run function arenaproject:skills/list/ultimate/broodmother/land
tp @s @e[type=item,tag=broodmother.this_item,limit=1]

# Scia del lancio: blu petrolio che sfuma nel rosso
execute if entity @s[tag=broodmother.launch] at @s run particle dust_color_transition{from_color:[0.000,0.373,0.416],to_color:[0.722,0.051,0.051],scale:1.2} ~ ~0.2 ~ 0.05 0.05 0.05 0 3 force

# Colpo (il primo nemico vicino, anche se non è il bersaglio)
execute if entity @s[tag=broodmother.armed] unless data storage arenaproject:game_memory round{ended:1b} at @s positioned ~ ~-0.4 ~ run function arenaproject:skills/list/ultimate/broodmother/strike with entity @s data

# Atterraggio (dal terzo tick: l'item parte appoggiato a terra)
execute if score @s ap.counter.ultimate2 matches 3.. if entity @e[type=item,tag=broodmother.this_item,nbt={OnGround:1b}] run return run function arenaproject:skills/list/ultimate/broodmother/land
execute if score @s ap.counter.ultimate2 matches 200.. run return run function arenaproject:skills/list/ultimate/broodmother/vanish

tag @e[type=item,tag=broodmother.this_item] remove broodmother.this_item
