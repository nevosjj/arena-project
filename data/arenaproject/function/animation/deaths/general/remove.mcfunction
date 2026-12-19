##############################################################
## Chiamata da animation/deaths/general/clean ||            ##
## animation/deaths/standard/burst                          ##
## Esecutore e posizione: un mannequin di un giustiziamento ##
## Via lui e i suoi passeggeri. Prima va sotto il mondo:    ##
## così non si vede la sua animazione di morte              ##
##############################################################

execute on passengers run kill @s
scoreboard players reset @s
tp @s ~ ~-1000 ~
kill @s
