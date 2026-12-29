#########################################################
## Chiamata da arenaproject:effects/disarm/tick        ##
## Esecutore e posizione: il giocatore                 ##
## La spada torna in mano: raccolta, o tornata da sola ##
#########################################################

data remove storage arenaproject:game_memory disarm_tick
playsound item.armor.equip_iron player @a ~ ~ ~ 2 1.5
playsound entity.item.pickup player @a ~ ~ ~ 1 0.9
playsound block.note_block.iron_xylophone player @s ~ ~ ~ 1 1.335
particle crit ~ ~1 ~ 0.3 0.4 0.3 0.1 10 force
function arenaproject:effects/disarm/end
function arenaproject:health/auxiliary/actionbar
