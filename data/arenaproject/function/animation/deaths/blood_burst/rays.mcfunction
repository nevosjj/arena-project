########################################################
## Chiamata da animation/deaths/blood_burst/tick      ##
## Esecutore e posizione: il marker | Macro: p (tono) ##
## Due raggi di luce che passano per la testa: barre  ##
## luminose (end rod) orientate a caso, nate sottili. ##
## blood_burst/grow le allunga il tick dopo           ##
########################################################

function arenaproject:animation/deaths/blood_burst/ray
function arenaproject:animation/deaths/blood_burst/ray
$playsound block.amethyst_block.chime player @a ~ ~ ~ 1.5 $(p)
$playsound block.beacon.power_select player @a ~ ~ ~ 0.6 $(p)
playsound entity.warden.heartbeat player @a ~ ~ ~ 1.3 1.1
particle end_rod ~ ~1.05 ~ 0.1 0.1 0.1 0.06 6 force
