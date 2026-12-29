#########################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt, al posto del ##
## resto della funzione                                                ##
## Esecutore: chi è in guardia (damage.victim)                         ##
## Attaccante: damage.dealer                                           ##
## Colpo di spada parato: non conta niente. Niente XP né combo, le     ##
## cariche di Zanne cremisi restano; il Pugno dello slime si consuma   ##
#########################################################################

# Suoni vanilla del colpo (quelli d'attacco si tolgono al tick dopo: arenaproject:health/sounds/silence_attack)
stopsound @a player entity.player.hurt
tag @s add hit.silence

execute as @a[tag=damage.dealer,tag=slime_punch.active] at @s run function arenaproject:skills/list/utility/slime_punch/end

# Parata
execute store result storage arenaproject:game_memory disarm_parry.ID int 1 run scoreboard players get @a[tag=damage.dealer,limit=1] ap.ID
function arenaproject:skills/list/utility/disarm/parry/strike

# Tag di attack_hurt
tag @a[tag=damage.dealer] remove damage.dealer
tag @s remove damage.victim

# Vita vanilla (come in arenaproject:health/math/incoming_damage)
effect give @s instant_health 1 10 true
