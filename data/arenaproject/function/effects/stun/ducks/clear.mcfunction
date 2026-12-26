#################################################################
## Chiamata da arenaproject:effects/stun/ducks/start           ##
## Macro: ID                                                   ##
## Toglie le paperelle rimaste di quel giocatore: stordito di  ##
## nuovo nello stesso tick in cui il primo stordimento finisce ##
#################################################################

$execute as @e[type=item_display,tag=stun.duck] if data entity @s data{ID:$(ID)} run kill @s
