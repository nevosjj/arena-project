###################################################################
## Chiamata da arenaproject:lobby/cleanup_player                 ##
## Esecutore: il giocatore rientrato | Macro: ID                 ##
## Toglie solo a lui i tag con l'ID di un altro giocatore (es.   ##
## vampiric_chain_target.1). Chi era offline a fine partita non  ##
## passa da arenaproject:match/clean/macro_tags, che pulisce @a. ##
## I tag sono gli stessi: uno nuovo va scritto in tutte e due    ##
###################################################################

$tag @s remove offensive.condition.user_$(ID)
$tag @s remove utility.condition.user_$(ID)
$tag @s remove support.condition.user_$(ID)
$tag @s remove ultimate.condition.user_$(ID)
$tag @s remove offensive.skill_target.$(ID)
$tag @s remove utility.skill_target.$(ID)
$tag @s remove support.skill_target.$(ID)
$tag @s remove ultimate.skill_target.$(ID)
$tag @s remove freeze_breath_$(ID).victim
$tag @s remove vampiric_chain_user.$(ID)
$tag @s remove vampiric_chain_target.$(ID)
$tag @s remove switch_user.$(ID)
$tag @s remove switch_target.$(ID)
$tag @s remove minecart_couple_$(ID)
$tag @s remove animation.loser_$(ID)
