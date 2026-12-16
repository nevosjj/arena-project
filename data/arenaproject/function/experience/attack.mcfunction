################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt      ##
## Esecutore: il giocatore che ha colpito (damage.dealer)     ##
## Aggiunge ap.experience_melee XP (expMelee della modalità). ##
################################################################

# XP per colpo a 0 (opzione della custom)
execute if score @s ap.experience_melee matches ..0 run return 0

# Statistiche post-partita (prima dell'aumento, stessa quantità sotto)
data modify storage arenaproject:game_memory xpStats.objective set value "melee_xp_generated"
execute store result storage arenaproject:game_memory xpStats.gain int 1 run scoreboard players get @s ap.experience_melee
function arenaproject:experience/stats with storage arenaproject:game_memory xpStats

# Già a 100: tutta l'XP è scarto (contata sopra), niente aumento
execute if score @s ap.experience_level matches 100.. run return 0

# Aggiunta di esperienza dopo l'attacco
scoreboard players operation @s ap.experience_level += @s ap.experience_melee
execute store result storage arenaproject:game_memory temporary_exp.expGain int 1.0 run scoreboard players get @s ap.experience_level
function arenaproject:experience/macro with storage arenaproject:game_memory temporary_exp
stopsound @s * entity.player.levelup
