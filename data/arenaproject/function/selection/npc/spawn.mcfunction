##########################################################
## Chiamata da arenaproject:selection/phase/start       ##
## Macro: arenaproject:map_data/1v1 temporary           ##
## (spawn1, spawn2, npcDistance)                        ##
## Un NPC per stanza di spawn                           ##
##########################################################

$function arenaproject:selection/npc/place {spawn:"$(spawn1)",distance:$(npcDistance)}
$function arenaproject:selection/npc/place {spawn:"$(spawn2)",distance:$(npcDistance)}
