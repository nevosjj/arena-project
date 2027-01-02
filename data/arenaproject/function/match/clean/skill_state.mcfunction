####################################################
## Chiamata da                                    ##
## arenaproject:match/round/new                   ##
## arenaproject:match/end/player                  ##
## Esecutore: un giocatore in partita             ##
## Azzera lo stato lasciato dalle abilità attive: ##
## tag dinamici, tag di stato, rallentamenti,     ##
## Favore Stellare. Non tocca i dati della        ##
## selezione                                      ##
####################################################

## Tag con ID (serve lo score ap.ID)
execute store result storage arenaproject:game_memory skill_state.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:match/clean/macro_tags with storage arenaproject:game_memory skill_state
data remove storage arenaproject:game_memory skill_state

## Ricarica ritardata (abilità rimaste IN USO)
tag @s remove support.in_use
tag @s remove utility.in_use

## Favore Stellare (le stelle le toglie macro_tags)
tag @s remove stellar_favor.active
scoreboard players reset @s ap.counter.support
scoreboard players reset @s ap.duration.support
scoreboard players reset @s ap.stat.ability_defense
scoreboard players reset @s ap.stat.melee_defense

## Canzone del Potere (contatore e durata azzerati qui sopra)
tag @s remove power_song.active
tag @s remove power_song.opened
scoreboard players reset @s ap.melody.song
scoreboard players reset @s ap.melody.song_end
function arenaproject:skills/list/support/power_song/member/end

## Portale (il marker lo toglie match/round/new o match/end/cleanup)
tag @s remove portal.active
tag @s remove portal.armed
scoreboard players reset @s ap.portal.hold

## Zanne cremisi (la fonte dei colpi la toglie macro_tags)
tag @s remove crimson_fangs.active
scoreboard players reset @s ap.melody.fangs
scoreboard players reset @s ap.counter.offensive
scoreboard players reset @s ap.duration.offensive
attribute @s minecraft:movement_speed modifier remove arenaproject:crimson_fangs/speed

## Pugno dello slime, carico o subito (il marker lo toglie match/round/new o match/end/cleanup)
tag @s remove slime_punch.active
tag @s remove slime_punch.spent
tag @s remove slime_punch.target
tag @s remove slime_punch.struck
scoreboard players reset @s ap.duration.utility
attribute @s minecraft:attack_knockback modifier remove arenaproject:slime_punch/knockback
attribute @s minecraft:scale modifier remove arenaproject:slime_punch/growth
attribute @s minecraft:bounciness modifier remove arenaproject:slime_punch/bounce

## Disarmo, guardia (le spade incrociate spariscono da sole)
function arenaproject:skills/list/utility/disarm/clear

## Rampino (gancio e corda li toglie match/round/new o match/end/cleanup)
function arenaproject:skills/list/utility/grapple/clear

## Abilità a carica e Sputo di seppia (i dati li toglie macro_tags)
function arenaproject:skills/auxiliary/charging/clear
tag @s remove squid_ink.active
tag @s remove squid_ink.rainbow
tag @s remove energy.paused
scoreboard players reset @s ap.squid_ink.hits

## Uovo di fenice (rinascita in corso)
tag @s remove phoenix_egg.rebirth
scoreboard players reset @s ap.melody.rebirth

## Armatura cactus (marker e spine li toglie match/round/new o match/end/cleanup)
tag @s remove cactus_armor.active
tag @s remove cactus_armor.ready
tag @s remove cactus_armor.armed
scoreboard players reset @s ap.cactus.time
scoreboard players reset @s ap.cactus.spines
scoreboard players reset @s ap.cactus.pulse
scoreboard players reset @s ap.cactus.hold

## Effetti subiti
function arenaproject:skills/list/offensive/burning_breath/burn/end
tag @s remove freeze_breath.slowed
scoreboard players reset @s ap.freeze_breath.counter
tag @s remove switch.stun_pending
tag @s remove end_teleport.player
tag @s remove end_teleport.speed
scoreboard players reset @s ap.end_teleport.counter
attribute @s minecraft:movement_speed modifier remove arenaproject:freeze_breath/slow
attribute @s minecraft:jump_strength modifier remove arenaproject:freeze_breath/jump_slow
attribute @s minecraft:movement_speed modifier remove arenaproject:end_teleport/speed
# Effetti comuni (stun/clear e disarm/clear, non end: gli oggetti non vanno rimessi; barrier/clear: niente schegge)
function arenaproject:effects/immobilize/end
function arenaproject:effects/stun/clear
function arenaproject:effects/disarm/clear
function arenaproject:effects/barrier/clear
function arenaproject:effects/poison/end
function arenaproject:effects/weakness/end
function arenaproject:effects/slow/end

## Anti-camp
function arenaproject:match/anticamp/reset
