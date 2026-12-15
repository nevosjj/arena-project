##########################################################
## Chiamata da arenaproject:match/intro/tick (versus)   ##
## "VS" sotto il primo nome                             ##
##########################################################

data modify storage arenaproject:stand intro.step set value 3

function arenaproject:match/intro/text {y:"13.5",grow:"ap.intro.grow_vs"}
data modify entity @e[type=text_display,tag=ap.intro.new,limit=1] text set value {text:"VS",color:"white",bold:true}
tag @e[type=text_display,tag=ap.intro.new] remove ap.intro.new

execute as @a[tag=in_game] at @s run function arenaproject:match/intro/sounds/versus
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run function arenaproject:match/intro/sounds/versus
