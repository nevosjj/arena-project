###################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/arc ##
## Esecutore: l'item del salto | Macro: i data dell'evocazione   ##
## (jumpOffset, millesimi di blocco)                             ##
## Sposta a caso il punto d'arrivo (ap.temp = dx, ap.temp3 = dz) ##
###################################################################

$execute store result score @s ap.counter.ultimate run random value -$(jumpOffset)..$(jumpOffset)
scoreboard players operation @s ap.temp += @s ap.counter.ultimate
$execute store result score @s ap.counter.ultimate run random value -$(jumpOffset)..$(jumpOffset)
scoreboard players operation @s ap.temp3 += @s ap.counter.ultimate
