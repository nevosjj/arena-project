##########################################################
## Chiamata da arenaproject:match/intro/tick (second)   ##
## Nome della seconda squadra sotto il VS (rosso),      ##
## con il suono grande                                  ##
##########################################################

data modify storage arenaproject:stand intro.step set value 4

function arenaproject:match/intro/text {y:"10.5",grow:"ap.intro.grow_name"}
data modify entity @e[type=text_display,tag=ap.intro.new,limit=1] text set from storage arenaproject:stand intro.line2
tag @e[type=text_display,tag=ap.intro.new] remove ap.intro.new

execute as @a[tag=in_game] at @s run function arenaproject:match/intro/sounds/name
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run function arenaproject:match/intro/sounds/name
