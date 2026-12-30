####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/find ##
## Esecutore e posizione: il giocatore che sta per rinascere      ##
## Spettatore finché l'uovo non si schiude (phoenix_egg/hatch).   ##
## round.dead: per tutto il resto è morto (danni, effetti,        ##
## anello, anti-camp, potenziamenti). phoenix_egg.rebirth: per    ##
## arenaproject:match/round/team_check è ancora in vita. Lo       ##
## toglie phoenix_egg/rebirth o health/deaths/health              ##
####################################################################

# Feedback
playsound entity.player.hurt player @a ~ ~ ~ 5 0
playsound entity.breeze.hurt player @a ~ ~ ~ 5 0.75
particle flash{color:[1.000,0.450,0.100,1.00]} ~ ~ ~ 0 0 0 0 0 force
particle flame ~ ~1 ~ 0.3 0.5 0.3 0.05 30 force
tellraw @a[predicate=arenaproject:in_arena] [\
    {"atlas":"minecraft:items","sprite":"item/gunpowder"},{"text":" "},\
    {"selector":"@s","color":"dark_red"},\
    {"text":" è morto, ma sta per rinascere dal suo uovo!","color":"gray"}]

# Stato
scoreboard players set @s ap.stat.current_health 0
tag @s add round.dead
tag @s add phoenix_egg.rebirth

# Si azzera tutto tranne le ricariche (prima di togliere energy.activated: lo stordimento deve rimettere gli oggetti)
function arenaproject:skills/list/ultimate/phoenix_egg/reset

# Fuori dal combattimento
tag @s remove energy.activated
gamemode spectator @s
execute if entity @s[tag=overtime.outside] run function arenaproject:match/overtime/ring/inside

# Melodia (arenaproject:melody/tick) e avviso
scoreboard players set @s ap.melody.rebirth 0
title @s times 0 45 5
title @s subtitle {"text":"ꜱᴛᴀɪ ʀɪɴᴀꜱᴄᴇɴᴅᴏ","color":"gold","bold":true}
title @s title ""

# Sidebar (MORTO) e actionbar
function arenaproject:match/display/update
function arenaproject:health/auxiliary/actionbar
