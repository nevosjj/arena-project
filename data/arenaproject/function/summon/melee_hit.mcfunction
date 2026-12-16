##################################################################################################
## Chiamata da arenaproject:summon/melee                                                        ##
## Esecutore e posizione: la hitbox colpita                                                     ##
## Danno = ap.stat.attack dell'attaccante, NESSUN bonus (energia, combo, Zanne cremisi:         ##
## le cariche non si consumano)                                                                 ##
##################################################################################################

# Danno
scoreboard players operation @s ap.melee_damage = @a[tag=summon.attacker,limit=1] ap.stat.attack
scoreboard players operation @s ap.incoming_damage += @s ap.melee_damage

# Iframes
scoreboard players set @s ap.summon.iframes 10

# Flusso danni
function arenaproject:summon/incoming_damage

# Controllo morte
execute if score @s ap.summon.health matches ..0 run function arenaproject:summon/death