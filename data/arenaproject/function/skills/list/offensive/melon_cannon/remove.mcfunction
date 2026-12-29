#######################################################################
## Chiamata da melon_cannon/{init,burst} || melon_cannon/slice/* ||  ##
## arenaproject:match/round/new || arenaproject:match/end/cleanup || ##
## arenaproject:lobby/close                                          ##
## Esecutore: il marker, il melone o una fetta                       ##
## Rimozione senza score fantasma                                    ##
#######################################################################

scoreboard players reset @s
kill @s
