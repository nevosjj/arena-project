################################################################
## Chiamata da arenaproject:health/texts/damage || heal ||    ##
## barrier                                                    ##
## Esecutore: il testo appena creato                          ##
## Lo sposta a caso entro 1 blocco. under 30: appena sopra il ##
## piano più alto dove si cammina (29). Il testo finisce sul  ##
## primo piano che trova sotto quella quota, quindi accanto a ##
## un'altura più bassa di 30 può ancora salirci               ##
################################################################

# Spread
spreadplayers ~ ~ 1 1 under 30 true @s

# Rimozione tag di filtro
tag @s remove new_text