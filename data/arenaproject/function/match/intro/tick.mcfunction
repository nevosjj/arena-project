##########################################################
## Chiamata da arenaproject:tick/stopwatches            ##
## (stopwatch arenaproject:match/intro)                 ##
## Passi della presentazione, uno alla volta            ##
## (arenaproject:stand intro.step):                     ##
## 0 -> 2s "Ecco i partecipanti!", 1 -> 5s prima        ##
## squadra, 2 -> 7s VS, 3 -> 8s seconda squadra,        ##
## 4 -> 11s fine (selezione e partita)                  ##
##########################################################

# Testi comparsi il tick prima: crescono fino alla misura vera (interpolazione)
execute as @e[type=text_display,tag=ap.intro.grow_name] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{scale:[7f,7f,7f]}}
execute as @e[type=text_display,tag=ap.intro.grow_vs] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{scale:[5f,5f,5f]}}
tag @e[type=text_display,tag=ap.intro.grow_name] remove ap.intro.grow_name
tag @e[type=text_display,tag=ap.intro.grow_vs] remove ap.intro.grow_vs

# Passi
execute if data storage arenaproject:stand intro{step:0} if stopwatch arenaproject:match/intro 2.. run function arenaproject:match/intro/steps/announce
execute if data storage arenaproject:stand intro{step:1} if stopwatch arenaproject:match/intro 5.. run function arenaproject:match/intro/steps/first
execute if data storage arenaproject:stand intro{step:2} if stopwatch arenaproject:match/intro 7.. run function arenaproject:match/intro/steps/versus
execute if data storage arenaproject:stand intro{step:3} if stopwatch arenaproject:match/intro 8.. run function arenaproject:match/intro/steps/second
execute if data storage arenaproject:stand intro{step:4} if stopwatch arenaproject:match/intro 11.. run function arenaproject:match/intro/end
