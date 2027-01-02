####################################################
## Chiamata da arenaproject:selection/panel/close ##
## Macro: ID (ap.ID)                              ##
####################################################

$kill @e[type=block_display,tag=selection.panel,nbt={data:{ID:$(ID)}}]
