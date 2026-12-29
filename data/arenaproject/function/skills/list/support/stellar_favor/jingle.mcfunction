########################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/tick,   ##
## ogni secondo                                                       ##
## Esecutore e posizione: il caster                                   ##
## Ciondolio di ametista e una nota: due note alternate, un tintinnio ##
## a secondo                                                          ##
########################################################################

playsound block.amethyst_block.step player @a ~ ~ ~ 2 1.6
execute if predicate arenaproject:skills/stellar_favor/even_second run playsound block.note_block.chime player @a ~ ~ ~ 0.6 1.498
execute unless predicate arenaproject:skills/stellar_favor/even_second run playsound block.note_block.chime player @a ~ ~ ~ 0.6 2
particle end_rod ~ ~1 ~ 0.4 0.4 0.4 0.01 1 force
