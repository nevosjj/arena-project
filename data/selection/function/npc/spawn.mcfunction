##########################################################
## Chiamata da selection:phase/start                    ##
## Macro: map_data:1v1 temporary                        ##
## (spawn1, spawn2, npcDistance)                        ##
## Un NPC per stanza di spawn                           ##
##########################################################

$function selection:npc/place {spawn:"$(spawn1)",distance:$(npcDistance)}
$function selection:npc/place {spawn:"$(spawn2)",distance:$(npcDistance)}
