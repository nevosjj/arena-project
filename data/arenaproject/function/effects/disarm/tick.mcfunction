##########################################################################
## Chiamata da arenaproject:tick/skills, dopo le abilità che ridanno la ##
## spada (Zanne cremisi)                                                ##
## Esecutore e posizione: un giocatore disarmato                        ##
## Slot della spada bloccato e tempi. Passata l'attesa la riprende      ##
## andandoci sopra; allo scadere, o alla morte, torna da sola           ##
##########################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/disarm/end

# Da stordito lo slot ha già l'uovo (arenaproject:effects/stun/items)
execute if entity @s[tag=energy.activated] unless score @s ap.effect.stunned matches 0.. run function arenaproject:effects/disarm/items

execute store result storage arenaproject:game_memory disarm_tick.ID int 1 run scoreboard players get @s ap.ID

# Ritorno automatico
scoreboard players remove @s ap.effect.disarmed 1
execute if score @s ap.effect.disarmed matches ..0 run return run function arenaproject:effects/disarm/back

# Attesa, poi si può raccogliere
execute if score @s ap.disarm.lock matches 1.. run scoreboard players remove @s ap.disarm.lock 1
execute if score @s ap.disarm.lock matches 0 run function arenaproject:effects/disarm/sword/ready with storage arenaproject:game_memory disarm_tick
execute unless score @s ap.disarm.lock matches 0.. if function arenaproject:effects/disarm/sword/near run return run function arenaproject:effects/disarm/back

# Scritta sopra la spada, solo quando cambia il secondo
execute if score @s ap.disarm.lock matches 1.. store result score @s ap.temp run compute entity @s integer arenaproject:effects/disarm/lock_seconds
execute unless score @s ap.disarm.lock matches 1.. store result score @s ap.temp run compute entity @s integer arenaproject:effects/disarm/away_seconds
execute unless score @s ap.temp = @s ap.disarm.shown run function arenaproject:effects/disarm/sword/label with storage arenaproject:game_memory disarm_tick
data remove storage arenaproject:game_memory disarm_tick
