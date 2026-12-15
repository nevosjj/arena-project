##########################################################
## Chiamata da arenaproject:match/intro/tick (first)    ##
## Nome della prima squadra in cielo (ciano), con il    ##
## suono grande                                         ##
##########################################################

data modify storage arenaproject:stand intro.step set value 2

function arenaproject:match/intro/text {y:"17",grow:"ap.intro.grow_name"}
data modify entity @e[type=text_display,tag=ap.intro.new,limit=1] text set from storage arenaproject:stand intro.line1
tag @e[type=text_display,tag=ap.intro.new] remove ap.intro.new

execute as @a[tag=in_game] at @s run function arenaproject:match/intro/sounds/name
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run function arenaproject:match/intro/sounds/name
