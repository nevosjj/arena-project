#################################################################
## Chiamata da arenaproject:tick/main, se c'è l'anello         ##
## Macro: arenaproject:game_memory ring (x, z, bw, bn, dx, dz) ##
## Tiene aggiornato il tag overtime.outside di chi è fuori.    ##
## Conta l'hitbox: chi tocca il bordo è dentro. A qualunque    ##
## altezza                                                     ##
#################################################################

# Round finito: nessuno è fuori
execute if data storage arenaproject:game_memory round{ended:1b} run return run execute as @a[tag=overtime.outside] run function arenaproject:match/overtime/ring/inside

# Anello chiuso (0x0): tutti fuori, anche chi sta al centro
execute if data storage arenaproject:game_memory ring{closed:1b} run return run execute as @a[tag=in_game,tag=!round.dead,tag=!overtime.outside] run function arenaproject:match/overtime/ring/outside

# Appena uscito
$execute positioned $(x).0 -64.0 $(z).0 positioned ~$(bw) ~ ~$(bn) as @a[tag=in_game,tag=!round.dead,tag=!overtime.outside] unless entity @s[dx=$(dx),dy=400,dz=$(dz)] run function arenaproject:match/overtime/ring/outside

# Appena rientrato
$execute positioned $(x).0 -64.0 $(z).0 positioned ~$(bw) ~ ~$(bn) as @a[tag=overtime.outside] if entity @s[dx=$(dx),dy=400,dz=$(dz)] run function arenaproject:match/overtime/ring/inside
