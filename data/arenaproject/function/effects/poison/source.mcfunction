#######################################################
## Chiamata da arenaproject:effects/poison/pulse     ##
## Macro: source (ap.ID di chi avvelena)             ##
## Nome di chi avvelena in damageFeedback.playerName ##
#######################################################

$data modify storage arenaproject:game_memory damageFeedback.playerName set from storage arenaproject:game_memory players[{ID:$(source)}].username
