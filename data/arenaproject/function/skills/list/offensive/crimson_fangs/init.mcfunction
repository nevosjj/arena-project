#####################################################################
## Chiamata da arenaproject:skills/activations/flow/marker         ##
## Esecutore: il caster                                            ##
## Zanne cremisi: cariche, durata e portata dai dati del marker.   ##
## Riattivata mentre è attiva: tutto da capo (cariche ricalcolate, ##
## durata piena)                                                   ##
#####################################################################

# Feedback
playsound minecraft:entity.evoker.prepare_attack voice @a ~ ~ ~ 0.7 1.3
playsound minecraft:entity.wolf.growl voice @a ~ ~ ~ 0.5 0.6
particle dust_color_transition{from_color:[0.863,0.078,0.235],to_color:[0.25,0.25,0.25],scale:1.2} ~ ~1 ~ 0.4 0.5 0.4 0 25 force
particle smoke ~ ~1 ~ 0.3 0.4 0.3 0.02 15 force

# Cariche, durata, portata e fonte dei colpi
function arenaproject:skills/list/offensive/crimson_fangs/setup with entity @e[type=marker,distance=..4,limit=1,sort=nearest,tag=crimson_fangs.marker] data
tag @s add crimson_fangs.active

# Cariche nell'actionbar
function arenaproject:health/auxiliary/actionbar

# Uccisione marker abilità
kill @e[type=marker,distance=..4,limit=1,sort=nearest,tag=crimson_fangs.marker]
