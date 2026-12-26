#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick ##
## Esecutore e posizione: il marker | Macro: i suoi data       ##
## Colpo: danno ai nemici nel raggio, suono e cerchio del      ##
## raggio alla base (solo in questo tick)                      ##
#################################################################

# Ricerca danno
function arenaproject:skills/auxiliary/targeting/search_damage with entity @s data

# Feedback sonoro
playsound entity.breeze.land hostile @a ~ ~ ~ 0.5 0.8 0.1

# Cerchio del raggio: verde per gli alleati, rosso per i nemici
execute positioned ~ ~0.1 ~ run function arenaproject:skills/auxiliary/ground_ring/show with entity @s data

# Prossimo colpo
$scoreboard players set @s ap.counter.offensive $(interval)
