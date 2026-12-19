############################################################
## Chiamata da arenaproject:health/math/incoming_damage   ##
## Esecutore: il giocatore appena arrivato a 0 di vita    ##
## Macro: damageFeedback (playerName)                     ##
## ap.ID di chi lo ha ucciso in ap.killer: serve al       ##
## giustiziamento (arenaproject:animation/deaths/general/ ##
## start). Niente score se non c'è un uccisore (anello)   ##
## o se si è ucciso da solo                               ##
############################################################

scoreboard players reset @s ap.killer

# Corpo a corpo: l'attaccante ha il tag damage.dealer | Abilità: si trova dal nome (playerName)
execute if score @s ap.melee_damage matches 1.. if entity @a[tag=damage.dealer] run scoreboard players operation @s ap.killer = @a[tag=damage.dealer,limit=1] ap.ID
$execute if score @s ap.ability_damage matches 1.. if entity @a[tag=in_game,name="$(playerName)"] run scoreboard players operation @s ap.killer = @a[tag=in_game,name="$(playerName)",limit=1] ap.ID

execute if score @s ap.killer = @s ap.ID run scoreboard players reset @s ap.killer
