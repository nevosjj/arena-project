##########################################################
## Chiamata da arenaproject:match/intro/steps/*         ##
## Macro: y (quota), grow (tag della misura finale,     ##
## letto da arenaproject:match/intro/tick)              ##
## Text_display gigante a nord dello stand (x 114.5,    ##
## z 4.5), sfondo nero scuro, sempre girato verso chi   ##
## guarda. Nasce piccolo, il tick dopo cresce. Il testo ##
## lo mette chi chiama (tag ap.intro.new)               ##
##########################################################

$summon text_display 114.5 $(y) 4.5 {Tags:["ap.intro.text","ap.intro.new","$(grow)"],billboard:"vertical",alignment:"center",shadow:1b,line_width:400,background:-603979776,brightness:{sky:15,block:15},view_range:4f,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.1f,0.1f,0.1f]},text:""}
