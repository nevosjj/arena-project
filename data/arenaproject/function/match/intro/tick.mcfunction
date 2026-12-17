##########################################################
## Chiamata da arenaproject:tick/stopwatches            ##
## (stopwatch arenaproject:match/intro)                 ##
## Macro: arenaproject:stand intro (tempi in secondi,   ##
## decisi in arenaproject:match/intro/start)            ##
## Passi della presentazione, uno alla volta            ##
## (intro.step): 0 -> announce, 1 -> first, 2 ->        ##
## versus, 3 -> second, 4 -> end. Conto alla rovescia   ##
## a parte (intro.beat): count1, count2, count3         ##
##########################################################

# Testi comparsi il tick prima: crescono fino alla misura vera (interpolazione)
execute as @e[type=text_display,tag=ap.intro.grow_name] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{scale:[7f,7f,7f]}}
execute as @e[type=text_display,tag=ap.intro.grow_vs] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{scale:[5f,5f,5f]}}
tag @e[type=text_display,tag=ap.intro.grow_name] remove ap.intro.grow_name
tag @e[type=text_display,tag=ap.intro.grow_vs] remove ap.intro.grow_vs

# Fanfara di "Ecco gli sfidanti..." (parte da arenaproject:match/intro/steps/announce)
execute as @a[scores={ap.melody.intro=0..}] at @s run function arenaproject:match/intro/sounds/fanfare

# Conto alla rovescia: note_block.hat che sale (come quello dei power-up)
$execute if data storage arenaproject:stand intro{beat:0} if stopwatch arenaproject:match/intro $(count1).. run function arenaproject:match/intro/countdown {beat:1,pitch:1.0}
$execute if data storage arenaproject:stand intro{beat:1} if stopwatch arenaproject:match/intro $(count2).. run function arenaproject:match/intro/countdown {beat:2,pitch:1.12}
$execute if data storage arenaproject:stand intro{beat:2} if stopwatch arenaproject:match/intro $(count3).. run function arenaproject:match/intro/countdown {beat:3,pitch:1.26}

# Passi
$execute if data storage arenaproject:stand intro{step:0} if stopwatch arenaproject:match/intro $(announce).. run function arenaproject:match/intro/steps/announce
$execute if data storage arenaproject:stand intro{step:1} if stopwatch arenaproject:match/intro $(first).. run function arenaproject:match/intro/steps/first
$execute if data storage arenaproject:stand intro{step:2} if stopwatch arenaproject:match/intro $(versus).. run function arenaproject:match/intro/steps/versus
$execute if data storage arenaproject:stand intro{step:3} if stopwatch arenaproject:match/intro $(second).. run function arenaproject:match/intro/steps/second
$execute if data storage arenaproject:stand intro{step:4} if stopwatch arenaproject:match/intro $(end).. run function arenaproject:match/intro/end
