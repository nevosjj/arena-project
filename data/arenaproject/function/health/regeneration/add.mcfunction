#################################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_heal (regen_heal) ##
## || arenaproject:powerup/types/heal/pick                                     ##
## Esecutore: il giocatore che riceve la cura rigenerativa                     ##
## Macro: power, name (fonte), playerName (di chi è, vuoto per le pozioni)     ##
## Somma $(power) a ap.stat.regeneration_pool (le pool si sommano).            ##
## La fonte va in coda, per il riepilogo (arenaproject:health/recap/regen)     ##
#################################################################################

# Fonte in coda (pool vuota: la coda riparte)
$data modify storage arenaproject:game_memory recap_heal set value {who:"$(playerName)",what:"$(name)",left:$(power)}
execute store result storage arenaproject:game_memory recap_heal.ID int 1 run scoreboard players get @s ap.ID
execute unless score @s ap.stat.regeneration_pool matches 1.. run function arenaproject:health/recap/regen/clear with storage arenaproject:game_memory recap_heal
function arenaproject:health/recap/regen/add with storage arenaproject:game_memory recap_heal
data remove storage arenaproject:game_memory recap_heal

$scoreboard players add @s ap.stat.regeneration_pool $(power)
