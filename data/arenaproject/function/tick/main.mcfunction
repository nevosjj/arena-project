###################################################################
## Chiamata da arenaproject:tick/gate (solo ad arena occupata)   ##
## Dimensione: arenaproject:world                                ##
## Tick principale della partita, dalla presentazione allo stand ##
###################################################################

## Selezione abilità (dialog): i pulsanti usano /trigger ap.selection.nav (vedi docs/selection.txt)
# Senza filtro su selecting: chi preme un pulsante a selezione finita riceve dialog clear dalla route
execute as @a[scores={ap.selection.nav=1..}] at @s run function arenaproject:selection/dialog/nav
# Pannello scuro dietro ai dialog
execute as @e[type=block_display,tag=selection.panel] run function arenaproject:selection/panel/tick with entity @s data

# Morti vanilla (/kill, vuoto): @e[type=player] e non @a, esclude chi non è ancora rinato
execute as @e[type=player,tag=in_game,scores={ap.deaths=1..}] at @s run function arenaproject:match/round/vanilla_death

# Oggetti al loro posto (buttati, mano sinistra, spostati): solo in combattimento
# Da storditi ci pensa arenaproject:effects/stun/items
execute as @a[tag=in_game,tag=energy.activated] unless score @s ap.effect.stunned matches 0.. run function arenaproject:skills/auxiliary/slots/check

# Controllo antispam
execute as @a[tag=in_game] run function arenaproject:tick/antispam

# Controllo stopwatches
function arenaproject:tick/stopwatches

# Controllo esperienza
execute as @a[tag=energy.activated] run function arenaproject:experience/tick

# Attesa tra due colpi di spada subiti (arenaproject:health/auxiliary/attack_hurt)
scoreboard players remove @a[scores={ap.sword.iframes=1..}] ap.sword.iframes 1

# Suoni d'attacco vanilla dei colpi corpo a corpo
execute as @a[tag=hit.silence] run function arenaproject:health/sounds/silence_attack

# Controllo danno recente
execute as @a[tag=in_game,scores={ap.recent_damage=1..}] run function arenaproject:health/auxiliary/recent_damage

# Eseguibile ogni 20 tick
execute if score #match ap.bool matches 1 as @a[tag=in_game,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":20}} run function arenaproject:tick/1second

# Controllo text_display danno
execute as @e[type=text_display,tag=feedback_text] at @s run function arenaproject:health/texts/tick

# Testi sopra la testa: nomi delle abilità e parole di stato
execute as @e[type=text_display,tag=head_text] at @s run function arenaproject:head_text/tick

## Skills
function arenaproject:tick/skills

## Potenziamenti
# Anteprima (cerchi e melodia prima della comparsa)
execute as @e[type=marker,tag=powerup.incoming] at @s run function arenaproject:powerup/logic/preview_tick
# In campo (fluttuazione, cerchi, raccolta)
execute as @e[type=marker,tag=powerup.active] at @s run function arenaproject:powerup/logic/tick
# Furia e Ghiaccio: durata, poi la fascia ai fianchi
execute as @a[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/tick
execute as @a[tag=powerup.ice] run function arenaproject:powerup/types/ice/tick
execute as @e[type=marker,tag=powerup.band] at @s run function arenaproject:powerup/band/tick with entity @s data

## Animazioni
# Morte: timer del round, poi i giustiziamenti
execute as @e[type=marker,tag=death.timer] run function arenaproject:animation/deaths/general/timer
execute as @e[type=mannequin,tag=death.actor] at @s run function arenaproject:animation/deaths/general/actor with entity @s data
execute as @e[type=marker,tag=death.actor] at @s run function arenaproject:animation/deaths/general/actor with entity @s data

## Anteprima dell'aggancio delle abilità con condizione raycast (visibile solo al giocatore)
execute as @a[tag=in_game,tag=!round.dead] at @s run function arenaproject:skills/auxiliary/range_preview/check
## Anteprima del punto d'arrivo (Teletrasporto dell'End), visibile solo al giocatore
execute as @a[tag=in_game,tag=!round.dead] at @s run function arenaproject:skills/auxiliary/destination_preview/check

## Rigenerazione
execute as @a[tag=in_game,scores={ap.stat.regeneration_pool=1..}] run function arenaproject:health/regeneration/tick

## Anti-camp: a round in corso, dall'apertura dei cancelli
execute unless data storage arenaproject:game_memory round{ended:1b} as @a[tag=in_game,tag=energy.activated,tag=!round.dead] run function arenaproject:match/anticamp/tick with storage arenaproject:match_data mode

## Anello dell'overtime: chi è fuori
execute if data storage arenaproject:game_memory ring.dx run function arenaproject:match/overtime/ring/tick with storage arenaproject:game_memory ring
# Danno Anello a chi è fuori, ogni ringDamageTicks tick
execute if data storage arenaproject:game_memory ring.dx run function arenaproject:match/overtime/ring/damage_tick with storage arenaproject:match_data mode

## Melodie degli avvisi (ricariche pronte, vita bassa)
execute as @a[tag=in_game] at @s run function arenaproject:melody/tick
