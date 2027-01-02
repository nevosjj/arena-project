##########################################################
## Chiamata da arenaproject:match/end/cleanup ||        ##
## arenaproject:lobby/cleanup_player                    ##
## Esecutore: un giocatore della partita                ##
## Pulisce solo il giocatore: inventario, squadra,      ##
## energia, attributi, stato delle abilità, tag.        ##
## Niente di globale (entità, stopwatch, storage).      ##
## Non toglie in_game: lo fa chi la chiama, alla fine   ##
##########################################################

# Pulizia inventario e copie degli oggetti (arenaproject:skills/auxiliary/slots/save)
clear @s
item replace entity @s enderchest.10 with air
item replace entity @s enderchest.11 with air
item replace entity @s enderchest.12 with air
item replace entity @s enderchest.13 with air

# Pulizia squadra
team leave @s[tag=in_game]

# Pulizia energia
experience set @s 0 levels
experience set @s 0 points

# Attributi
execute as @s[tag=in_game] run attribute @s minecraft:attack_damage base set 0.0
execute as @s[tag=in_game] run attribute @s minecraft:max_health base set 10.0
execute as @s[tag=in_game] run attribute @s minecraft:knockback_resistance base set 1.0
execute as @s[tag=in_game] run attribute @s minecraft:entity_interaction_range base set 3.0

## Stato abilità: tag con ID, tag di stato, rallentamenti
# Prima del reset degli obiettivi, serve lo score ap.ID
function arenaproject:match/clean/skill_state

## Tags
tag @s remove round.dead
tag @s remove round.loser
tag @s remove round.winner
tag @s remove game.winner
tag @s remove energy.activated
tag @s remove support_down
tag @s remove utility_down
tag @s remove ultimate_down
tag @s remove powerup.berserk
tag @s remove powerup.ice
tag @s remove hit.silence
tag @s remove range_preview.locked
tag @s remove overtime.outside
tag @s remove admin.immortal
tag @s remove grapple.test

# Selezione (se la partita finisce durante la selezione)
dialog clear @s[tag=selecting]
execute if entity @s[tag=selecting] run function arenaproject:selection/panel/close
tag @s remove selecting
tag @s remove selection.admin
tag @s remove done_selecting
tag @s remove must_select.offensive
tag @s remove must_select.utility
tag @s remove must_select.support
tag @s remove must_select.ultimate

# Condizioni di attivazione
tag @s remove offensive.condition.raycast
tag @s remove offensive.condition.area
tag @s remove utility.condition.raycast
tag @s remove utility.condition.area
tag @s remove support.condition.raycast
tag @s remove support.condition.area
tag @s remove ultimate.condition.raycast
tag @s remove ultimate.condition.area
tag @s remove offensive.destination_preview
tag @s remove utility.destination_preview
tag @s remove support.destination_preview
tag @s remove ultimate.destination_preview
tag @s remove condition.rotation.target
tag @s remove silent.cooldown.feedback
