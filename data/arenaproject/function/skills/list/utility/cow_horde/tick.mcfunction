################################################################
## Chiamata da arenaproject:tick/skills                       ##
## Esecutore e posizione: l'evocazione (hitbox della mucca)   ##
## Macro: i suoi data                                         ##
## Ogni tick: durata, mucca visiva, crescita, passi, contatto ##
## (solo da adulta) e avanzamento. La mucca segue la hitbox   ##
## con un tick di ritardo (il movimento è in fondo)           ##
################################################################

## Caso base: fine durata
execute if score @s ap.duration.utility matches ..0 run return run function arenaproject:skills/list/utility/cow_horde/die
scoreboard players remove @s ap.duration.utility 1

# Mucca visiva al posto della hitbox
tp @e[type=cow,tag=cow_horde.cow,distance=..0.6,sort=nearest,limit=1] ~ ~ ~

# Crescita (una volta sola, quando il contatore arriva a 0)
scoreboard players remove @s ap.counter.utility 1
execute if score @s ap.counter.utility matches 0 run function arenaproject:skills/list/utility/cow_horde/grow

# Passi
scoreboard players remove @s ap.counter.utility2 1
$execute if score @s ap.counter.utility2 matches ..0 run function arenaproject:skills/list/utility/cow_horde/step {stepInterval:$(stepInterval)}

# Contatto con un nemico (solo da adulta): danno, stordimento o evocazione distrutta, poi esplode
execute if entity @s[tag=cow_horde.adult] if function arenaproject:skills/list/utility/cow_horde/contact run return run function arenaproject:skills/list/utility/cow_horde/die

# Avanzamento (per ultimo)
function arenaproject:skills/list/utility/cow_horde/move with entity @s data
