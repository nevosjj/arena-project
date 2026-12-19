########################################################################
## Chiamata da arenaproject:powerup/types/ice/hit, o da comando       ##
## Esecutore: il giocatore rallentato                                 ##
## Macro: power (percentuale, due cifre: 10-99), duration (tick)      ##
## Rallentamento: riduce movimento e salto. Riapplicato, sostituisce  ##
## quello che c'è. Si somma ai rallentamenti con un modificatore loro ##
## (Respiro congelante)                                               ##
########################################################################

$scoreboard players set @s ap.effect.slowed $(duration)

attribute @s minecraft:movement_speed modifier remove arenaproject:effect/slowed
attribute @s minecraft:jump_strength modifier remove arenaproject:effect/slowed
$attribute @s minecraft:movement_speed modifier add arenaproject:effect/slowed -0.$(power) add_multiplied_base
$attribute @s minecraft:jump_strength modifier add arenaproject:effect/slowed -0.$(power) add_multiplied_base

function arenaproject:health/auxiliary/actionbar
