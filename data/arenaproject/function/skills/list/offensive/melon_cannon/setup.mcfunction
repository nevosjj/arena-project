######################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/init ##
## Esecutore e posizione: il melone | Rotazione: il caster          ##
## Macro: i suoi data (motion, lift, power, maxBounces)             ##
## Punteggi del melone:                                             ##
## ap.motion.x1/y1/z1   -> velocità, in millesimi di blocco a tick  ##
## ap.temp              -> tick di volo                             ##
## ap.temp2             -> danno attuale                            ##
## ap.temp3             -> rimbalzi buoni rimasti                   ##
## ap.duration.offensive -> tick al prossimo quarto di giro         ##
######################################################################

tag @s remove melon_cannon.new
scoreboard players set @s ap.temp 0
$scoreboard players set @s ap.temp2 $(power)
$scoreboard players set @s ap.temp3 $(maxBounces)
scoreboard players set @s ap.duration.offensive 2

# Ingombro per le collisioni (physics/*): face = distanza della faccia dal centro, side = punti controllati ai lati
# (meno della faccia: non si impiglia nel pavimento), snap = dove si ferma il centro contro il blocco
data modify entity @s data.body set value {plus:{face:0.32d,side:0.2d,snap:-0.321d},minus:{face:-0.32d,side:0.2d,snap:1.321d}}
# Quarti di giro del rotolamento (melon_cannon/roll)
data modify entity @s data.spin set value [[0.7071f,0f,0f,0.7071f],[1f,0f,0f,0f],[0.7071f,0f,0f,-0.7071f],[0f,0f,0f,1f]]

# Velocità e direzione. lift: spinta verso l'alto in più (millesimi di blocco a tick), per un arco più alto
$function arenaproject:skills/auxiliary/set_motion {motion:$(motion)}
function arenaproject:skills/list/offensive/melon_cannon/read_motion
$scoreboard players add @s ap.motion.y1 $(lift)
execute at @s run function arenaproject:skills/list/offensive/melon_cannon/face

# Primo tick subito: compare già un blocco avanti, non davanti agli occhi
execute at @s run function arenaproject:skills/list/offensive/melon_cannon/tick with entity @s data
