############################################################################
## Chiamata da arenaproject:tick/skills, dopo stellar_favor/tick          ##
## Esecutore e posizione: una parte (testa, guscio o linea) | Macro: i    ##
## suoi data (ID)                                                         ##
## Segue il caster e gli gira intorno, 4° a tick. Caster uscito: sparisce ##
############################################################################

$execute unless entity @a[tag=stellar_favor.active,scores={ap.ID=$(ID)}] run return run function arenaproject:skills/list/support/stellar_favor/star/remove

$execute at @a[tag=stellar_favor.active,scores={ap.ID=$(ID)},limit=1] rotated as @s run tp @s ~ ~0.9 ~ ~4 0

# Appena nata: aspetta un tick (il client deve prima vederla minuscola), poi si apre
execute if entity @s[tag=stellar_favor.seed] run return run tag @s remove stellar_favor.seed
execute unless entity @s[tag=stellar_favor.opened] run return run function arenaproject:skills/list/support/stellar_favor/star/open

# Guscio: un quarto di giro al secondo
scoreboard players add @s[tag=stellar_favor.shell] ap.duration.support 1
execute if entity @s[tag=stellar_favor.shell] if predicate arenaproject:skills/stellar_favor/second run function arenaproject:skills/list/support/stellar_favor/star/spin

# Scia sottile dietro la stella
execute if entity @s[tag=stellar_favor.star] at @s rotated ~-12 0 run particle dust_color_transition{from_color:[1.0,0.93,0.65],to_color:[0.25,0.5,1.0],scale:0.45} ^ ^ ^1.06 0.02 0.02 0.02 0 1 force
