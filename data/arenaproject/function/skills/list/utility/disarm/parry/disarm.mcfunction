###########################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/parry/read        ##
## Macro: arenaproject:game_memory disarm_parry (ID, lock, away, spread) ##
## Disarma chi ha causato il danno, a qualsiasi distanza, se è ancora in ##
## vita                                                                  ##
###########################################################################

$execute as @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(ID)},limit=1] run function arenaproject:match/anticamp/reset
$execute as @a[tag=in_game,tag=!round.dead,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:effects/disarm/apply {lock:$(lock),away:$(away),spread:$(spread)}
