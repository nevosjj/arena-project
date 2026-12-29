#############################################################################################
## Chiamata da arenaproject:skills/list/support/power_song/setup, solo se la parte non è 0 ##
## Esecutore e posizione: un vivo della squadra, caster compreso                           ##
## Macro: amount (HP), duration (tick)                                                     ##
#############################################################################################

$function arenaproject:effects/barrier/apply {amount:$(amount),duration:$(duration)}
playsound block.amethyst_block.resonate player @a ~ ~ ~ 1.5 0.8
