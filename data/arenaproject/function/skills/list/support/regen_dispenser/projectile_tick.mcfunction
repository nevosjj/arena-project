#################################################################################
## Chiamata da arenaproject:tick/skills                                        ##
## Esecutore e posizione: il proiettile | Macro: i suoi data                   ##
## Attraversa i nemici, cura il primo alleato che tocca.                       ##
## Lo uccide la heal_consequence, oppure projectile_end (muro o fine gittata). ##
#################################################################################

# Feedback
playsound entity.item.pickup ambient @a ~ ~ ~ 2 0.7

# Check
scoreboard players add @s ap.temp 1
execute if function arenaproject:skills/auxiliary/wall_check run return run function arenaproject:skills/list/support/regen_dispenser/projectile_end
$execute if score @s ap.temp matches $(distance).. run return run function arenaproject:skills/list/support/regen_dispenser/projectile_end

# Collisione misurata all'altezza del busto (il proiettile mira agli occhi)
execute positioned ~ ~-0.9 ~ run function arenaproject:skills/auxiliary/targeting/search_heal_single with entity @s data
