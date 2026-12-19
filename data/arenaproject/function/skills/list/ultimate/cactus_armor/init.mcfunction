###################################################################
## Chiamata da arenaproject:skills/activations/flow/marker       ##
## Esecutore e posizione: il caster                              ##
## Armatura cactus: il marker dell'abilità resta vivo con i suoi ##
## data, e allo scoppio è la fonte del danno. Le spine sono      ##
## 15 block_display che seguono il caster (cactus_armor/tick)    ##
###################################################################

function arenaproject:skills/list/ultimate/cactus_armor/setup with entity @e[type=marker,tag=cactus_armor.marker,distance=..2,limit=1,sort=nearest] data

# Vetro IN USO finché non si può sparare: poi cactus_armor/bloom mette l'oggetto di riattivazione
function arenaproject:skills/activations/flow/unavailable {hotbarIndex:3,skillTYPE_txt:"ultimate",glassItem:"orange_stained_glass_pane",glassName:"IN USO",glassColor:"gold"}

# Feedback
playsound block.cactus_flower.place player @a ~ ~ ~ 2 0.6
playsound enchant.thorns.hit player @a ~ ~ ~ 2 0.7
playsound item.armor.equip_turtle player @a ~ ~ ~ 2 0.6
particle block{block_state:"minecraft:cactus"} ~ ~1 ~ 0.4 0.5 0.4 0 40 force

function arenaproject:health/auxiliary/actionbar
