#####################################################################
## Chiamata da arenaproject:outfit/give || outfit/cactus           ##
## Esecutore: un giocatore con gli stivali appena messi            ##
## Aggiunge l'incantesimo della spinta (impulse/apply). In un file ##
## a parte: se il mondo non è stato riavviato l'incantesimo non    ##
## esiste, e si perde solo questo e non tutta l'armatura           ##
#####################################################################

item modify entity @s armor.feet {type:"minecraft:set_enchantments",enchantments:{"arenaproject:impulse":1},add:true}
