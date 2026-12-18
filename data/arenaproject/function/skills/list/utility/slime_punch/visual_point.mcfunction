########################################################
## Chiamata da slime_punch/visual_drop                ##
## Posizione: il giocatore con il pugno carico        ##
## Macro: slime_view (angle, turn, y)                 ##
## Goccia, con uno schizzo quando tocca terra (y = 0) ##
########################################################

$execute rotated $(angle) 0 rotated ~$(turn) 0 positioned ~ ~$(y) ~ run particle dust{color:[0.45,0.78,0.36],scale:1.6} ^ ^0.15 ^0.95 0.02 0.02 0.02 0 2 force
$execute if data storage arenaproject:game_memory slime_view{y:0.0f} rotated $(angle) 0 rotated ~$(turn) 0 run particle item_slime ^ ^0.1 ^0.95 0.08 0.02 0.08 0 5 force
