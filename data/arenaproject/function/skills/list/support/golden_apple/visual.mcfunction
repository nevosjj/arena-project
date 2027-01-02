################################################################################
## Chiamata da arenaproject:skills/list/support/golden_apple/heal_consequence ##
## Posizione: il giocatore curato                                             ##
################################################################################

particle heart ~ ~1 ~ 1.5 1.5 1.5 0.05 10
particle minecraft:item{item:"enchanted_golden_apple"} ~ ~1 ~ 0.2 0.6 0.2 0.4 15
playsound minecraft:entity.player.burp voice @a ~ ~ ~ 2 1.2
playsound minecraft:entity.generic.eat player @a ~ ~ ~ 2 0.8
playsound minecraft:entity.item.pickup voice @a ~ ~ ~ 2 0