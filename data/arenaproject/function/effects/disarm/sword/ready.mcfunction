##########################################################################
## Chiamata da arenaproject:effects/disarm/tick, una volta sola         ##
## Esecutore: il giocatore disarmato | Macro: ID                        ##
## Da qui la può raccogliere: la spada prende il luccichio e la scritta ##
## passa ai secondi del ritorno automatico                              ##
##########################################################################

scoreboard players reset @s ap.disarm.lock
scoreboard players reset @s ap.disarm.shown
$execute as @e[type=item_display,tag=disarm.sword,scores={ap.ID=$(ID)}] run data modify entity @s item.components."minecraft:enchantment_glint_override" set value true
$execute at @e[type=item_display,tag=disarm.sword,scores={ap.ID=$(ID)}] run playsound block.note_block.iron_xylophone player @a ~ ~ ~ 1 1.189
