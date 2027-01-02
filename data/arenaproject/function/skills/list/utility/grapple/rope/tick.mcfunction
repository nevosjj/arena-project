#####################################################################
## Chiamata da arenaproject:tick/skills, dopo il gancio            ##
## Esecutore: un nodo | Macro: i suoi data (ID, at)                ##
## Sulla linea tra il giocatore e il gancio, ad at blocchi da lui. ##
## Se il gancio è più vicino sta sul gancio, e il tratto non si    ##
## vede. Su un nemico, o con il gancio a meno di 4 blocchi, sta    ##
## 0,6 oltre: un mob ferma il mirino, e coprirebbe il nemico o il  ##
## tasto per riattivare                                            ##
#####################################################################

$tag @e[type=marker,tag=grapple.hook,scores={ap.ID=$(ID)},limit=1] add grapple.end
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] positioned ~ ~1 ~ if entity @e[type=marker,tag=grapple.end,distance=..4] run tag @s add grapple.behind
execute if entity @e[type=marker,tag=grapple.end,tag=grapple.hooked] run tag @s add grapple.behind
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] positioned ~ ~1 ~ if entity @e[type=marker,tag=grapple.end,distance=$(at)..] facing entity @e[type=marker,tag=grapple.end,limit=1] feet positioned ^ ^ ^$(at) run tp @s ~ ~-0.4 ~
$execute if entity @s[tag=!grapple.behind] at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] positioned ~ ~1 ~ unless entity @e[type=marker,tag=grapple.end,distance=$(at)..] at @e[type=marker,tag=grapple.end,limit=1] run tp @s ~ ~-0.4 ~
$execute if entity @s[tag=grapple.behind] at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] positioned ~ ~1 ~ unless entity @e[type=marker,tag=grapple.end,distance=$(at)..] facing entity @e[type=marker,tag=grapple.end,limit=1] feet positioned as @e[type=marker,tag=grapple.end,limit=1] positioned ^ ^ ^0.6 run tp @s ~ ~-0.4 ~
tag @s remove grapple.behind
tag @e[type=marker,tag=grapple.end] remove grapple.end
