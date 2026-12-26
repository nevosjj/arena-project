#########################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/tick     ##
## Esecutore e posizione: il caster (cactus_armor.current)             ##
## Macro: arenaproject:game_memory cactus (bob, altezza dell'ondeggio) ##
## I cactus lo inseguono, girati come lui. Il ritardo si vede poco     ##
## perché sono staccati dal corpo                                      ##
#########################################################################

$execute as @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID run tp @s ~ ~$(bob) ~ ~ 0
