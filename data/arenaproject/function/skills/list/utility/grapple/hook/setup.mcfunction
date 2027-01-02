####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/init      ##
## Esecutore e posizione: il gancio | Rotazione: il giocatore     ##
## Macro: i suoi data (motion, lift). Punteggi del gancio:        ##
## ap.motion.x1/y1/z1  -> velocità, in millesimi di blocco a tick ##
## ap.temp             -> tick di volo, poi da quando è piantato  ##
## ap.duration.utility -> tick al prossimo quarto di giro         ##
####################################################################

tag @s remove grapple.new
scoreboard players operation @s ap.ID = @a[tag=grapple.owner,limit=1] ap.ID
execute store result entity @s data.ID int 1 run scoreboard players get @s ap.ID
scoreboard players set @s ap.temp 0
scoreboard players set @s ap.duration.utility 2

# Velocità
$function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}
execute store result score @s ap.motion.x1 run data get entity @s Motion[0] 1000
execute store result score @s ap.motion.y1 run data get entity @s Motion[1] 1000
execute store result score @s ap.motion.z1 run data get entity @s Motion[2] 1000
$scoreboard players add @s ap.motion.y1 $(lift)

# L'incudine gira in avanti
execute rotated ~ 0 as @e[type=item_display,tag=grapple.anvil,tag=grapple.new] run rotate @s ~ ~
tag @e[type=item_display,tag=grapple.anvil] remove grapple.new
