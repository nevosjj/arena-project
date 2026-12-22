############################################################
## Chiamata dallo start di un giustiziamento              ##
## Esecutore: il morto                                    ##
## Veste gli item_display appena nati: death.dress_skin   ##
## prende la testa con la skin del morto, death.dress_hat ##
## quello che portava in testa. Poi via i due tag         ##
############################################################

loot replace entity @e[type=item_display,tag=death.dress_skin,limit=1] contents loot arenaproject:animation/player_head
item replace entity @e[type=item_display,tag=death.dress_hat,limit=1] contents from entity @s armor.head
tag @e[type=item_display,tag=death.dress_skin] remove death.dress_skin
tag @e[type=item_display,tag=death.dress_hat] remove death.dress_hat
