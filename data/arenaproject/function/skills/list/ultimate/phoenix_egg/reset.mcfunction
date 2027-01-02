###############################################################
## Chiamata da phoenix_egg/start || phoenix_egg/rebirth      ##
## Esecutore e posizione: il giocatore che rinasce           ##
## Azzera XP, effetti, potenziamenti e abilità attive. Le    ##
## ricariche no: un'abilità IN USO finisce con la sua end,   ##
## così la ricarica parte. Le evocazioni restano in campo.   ##
## Due volte: alla rinascita toglie gli effetti arrivati con ##
## il colpo mortale (le damage_consequence girano dopo)      ##
###############################################################

# Effetti
function arenaproject:skills/auxiliary/remove_debuff
execute if score @s ap.effect.barrier matches 0.. run function arenaproject:effects/barrier/end
execute if entity @s[tag=end_teleport.speed] run scoreboard players set @s ap.end_teleport.counter 0
execute if entity @s[tag=end_teleport.speed] run function arenaproject:skills/list/utility/end_teleport/remove
execute if entity @s[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/end
execute if entity @s[tag=powerup.ice] run function arenaproject:powerup/types/ice/end
function arenaproject:health/regeneration/remove
function arenaproject:match/anticamp/reset

# Abilità attive
execute if entity @s[tag=crimson_fangs.active] run function arenaproject:skills/list/offensive/crimson_fangs/end
execute if entity @s[tag=charging.active] run function arenaproject:skills/auxiliary/charging/finish {to:"cancel"}
execute if entity @s[tag=squid_ink.active] run function arenaproject:skills/list/offensive/squid_ink/end
execute if entity @s[tag=portal.active] run function arenaproject:skills/list/support/portal/end
execute if entity @s[tag=slime_punch.active] run function arenaproject:skills/list/utility/slime_punch/end
execute if entity @s[tag=disarm.guard] run function arenaproject:skills/list/utility/disarm/end
execute if entity @s[tag=grapple.active] run function arenaproject:skills/list/utility/grapple/cancel
execute if score @s ap.grapple.boost matches 0.. run function arenaproject:skills/list/utility/grapple/reward/end
execute if entity @s[tag=stellar_favor.active] run function arenaproject:skills/list/support/stellar_favor/end
execute if entity @s[tag=power_song.active] run function arenaproject:skills/list/support/power_song/end
execute if score @s ap.power_song.time matches 0.. run function arenaproject:skills/list/support/power_song/member/end

# Catene vampiriche: la sua e quelle che lo tengono agganciato
tag @s add phoenix_egg.reset
execute as @e[type=marker,tag=vampiric_chain.marker] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/chain_end with entity @s data
tag @s remove phoenix_egg.reset

# XP, combo e danni recenti
scoreboard players set @s ap.experience_timer 0
scoreboard players set @s ap.experience_level 0
scoreboard players set @s ap.experience_combo 0
scoreboard players set @s ap.stat.combo 0
experience set @s 0 levels
experience set @s 0 points
function arenaproject:health/auxiliary/reset_rdmg
