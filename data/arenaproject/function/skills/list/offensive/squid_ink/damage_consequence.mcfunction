######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Esecutore e posizione: il bersaglio (giocatore o evocazione)     ##
## Macro: targetSource (ID, color, rainbowHits)                     ##
######################################################################

# Il proiettile si ferma (lo toglie squid_ink/projectile_tick)
tag @e[type=item,tag=target.source,limit=1] add squid_ink.hit

# Schizzo (solo inchiostro arcobaleno)
$execute if entity @e[type=item,tag=target.source,tag=squid_ink.rainbow_shot,limit=1] run particle dust{color:$(color),scale:1.2} ~ ~1 ~ 0.25 0.35 0.25 0 8 force

# Colpi verso l'arcobaleno: solo sui giocatori, non se parati (Disarmo)
$execute if entity @s[type=player,tag=!disarm.parried] as @a[tag=squid_ink.active,tag=!squid_ink.rainbow,scores={ap.ID=$(ID)}] at @s run function arenaproject:skills/list/offensive/squid_ink/count {rainbowHits:$(rainbowHits)}
