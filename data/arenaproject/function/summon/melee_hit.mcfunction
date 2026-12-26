#############################################################################
## Chiamata da arenaproject:summon/melee                                   ##
## Esecutore e posizione: la hitbox colpita                                ##
## Danno = ap.stat.attack dell'attaccante, senza bonus (energia, combo).   ##
## Zanne cremisi: se l'evocazione regge il colpo, una carica diventa danno ##
## abilità (crimson_fangs/summon_hit)                                      ##
#############################################################################

# Danno
scoreboard players operation @s ap.melee_damage = @a[tag=summon.attacker,limit=1] ap.stat.attack
scoreboard players operation @s ap.incoming_damage += @s ap.melee_damage

# Iframes
scoreboard players set @s ap.summon.iframes 10

# Flusso danni
function arenaproject:summon/incoming_damage

# Controllo morte
execute if score @s ap.summon.health matches ..0 run return run function arenaproject:summon/death

# Zanne cremisi
execute if entity @a[tag=summon.attacker,tag=crimson_fangs.active] run function arenaproject:skills/list/offensive/crimson_fangs/summon_hit
