######################################################################
## Chiamata da arenaproject:skills/auxiliary/targeting/apply_damage ##
## Esecutore e posizione: il bersaglio (giocatore o evocazione)     ##
## Il melone si rompe (lo fa melon_cannon/tick, a fine movimento)   ##
######################################################################

tag @e[type=item_display,tag=target.source,limit=1] add melon_cannon.broken
playsound entity.player.attack.strong player @a ~ ~ ~ 2 0.8
