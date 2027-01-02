###################################
## Lista tick utile alle abilità ##
###################################

# Effetti comuni (arenaproject:effects/*)
execute as @a[scores={ap.effect.immobilized=0..}] at @s run function arenaproject:effects/immobilize/tick
execute as @a[scores={ap.effect.stunned=0..}] at @s run function arenaproject:effects/stun/tick
execute as @e[type=item_display,tag=stun.duck] at @s run function arenaproject:effects/stun/ducks/tick with entity @s data
execute as @a[scores={ap.effect.barrier=0..}] at @s run function arenaproject:effects/barrier/tick
execute as @e[type=item_display,tag=barrier.glass] run function arenaproject:effects/barrier/shell/owner_check with entity @s data
execute as @e[type=item_display,tag=barrier.shard] run function arenaproject:effects/barrier/shell/shard
execute as @a[scores={ap.effect.poisoned=0..}] at @s run function arenaproject:effects/poison/tick
execute as @a[scores={ap.effect.slowed=0..}] at @s run function arenaproject:effects/slow/tick
execute as @a[scores={ap.effect.weakened=0..}] at @s run function arenaproject:effects/weakness/tick

# Interaction (Evocazioni)
execute as @e[type=interaction,tag=player_summon] at @s run function arenaproject:summon/tick

# Favore Stellare
execute as @a[tag=stellar_favor.active] at @s run function arenaproject:skills/list/support/stellar_favor/tick
execute as @e[tag=stellar_favor.part] at @s run function arenaproject:skills/list/support/stellar_favor/star/tick with entity @s data

# Canzone del Potere: chi suona, il bonus XP della squadra, le note di chiusura
execute as @a[tag=power_song.active] at @s run function arenaproject:skills/list/support/power_song/tick
execute as @a[scores={ap.power_song.time=0..}] at @s run function arenaproject:skills/list/support/power_song/member/tick
execute as @a[scores={ap.melody.song_end=0..}] at @s run function arenaproject:skills/list/support/power_song/outro

# Cookie blaster
execute as @e[type=item,tag=cookie.projectile,tag=ready] at @s run function arenaproject:skills/list/offensive/cookie_blaster/tick with entity @s data

# Freeze breath
execute as @a[tag=freeze_breath.slowed] at @s run function arenaproject:skills/list/offensive/freeze_breath/remove

# Respiro ustionante: le fiamme, poi chi è ustionato
execute as @e[type=marker,tag=burning_breath.ready] at @s run function arenaproject:skills/list/offensive/burning_breath/tick
execute as @a[scores={ap.burning_breath.time=0..}] at @s run function arenaproject:skills/list/offensive/burning_breath/burn/tick

# End teleport
execute as @a[tag=end_teleport.speed] run function arenaproject:skills/list/utility/end_teleport/remove

# Zanne cremisi
execute as @a[tag=crimson_fangs.active] at @s run function arenaproject:skills/list/offensive/crimson_fangs/tick

# Abilità a carica (tasto premuto) e Sputo di seppia. Proiettili prima dello spruzzo: quelli nuovi volano per un tick
execute as @e[type=item,tag=squid_ink.projectile] at @s run function arenaproject:skills/list/offensive/squid_ink/projectile_tick with entity @s data
execute as @a[tag=charging.active] at @s run function arenaproject:skills/auxiliary/charging/tick
execute as @a[tag=squid_ink.active] at @s run function arenaproject:skills/list/offensive/squid_ink/tick

# Cannone di Meloni: il melone in volo, poi le angurie (prima del Tornado, che respinge il melone)
execute as @e[type=item_display,tag=melon_cannon.projectile] at @s run function arenaproject:skills/list/offensive/melon_cannon/tick with entity @s data
execute as @e[type=item_display,tag=melon_cannon.slice] at @s run function arenaproject:skills/list/offensive/melon_cannon/slice/tick with entity @s data

# Tornado
execute as @e[type=marker,tag=tornado.marker] at @s run function arenaproject:skills/list/offensive/tornado/tick with entity @s data

# Orda di mucche (l'evocazione è la hitbox, la mucca la segue)
execute as @e[type=interaction,tag=cow_horde.summon] at @s run function arenaproject:skills/list/utility/cow_horde/tick with entity @s data

# Pugno dello slime: spinta extra da togliere, pugno carico, volo, schizzo sul muro
execute as @a[tag=slime_punch.spent] run function arenaproject:skills/list/utility/slime_punch/settle
execute as @a[tag=slime_punch.active] at @s run function arenaproject:skills/list/utility/slime_punch/tick
execute as @e[type=marker,tag=slime_punch.flight] at @s run function arenaproject:skills/list/utility/slime_punch/flight/tick with entity @s data
execute as @e[type=block_display,tag=slime_punch.splat] run function arenaproject:skills/list/utility/slime_punch/splat/tick

# Disarmo: chi è in guardia e le sue spade, poi i disarmati (dopo Zanne cremisi, che a fine durata ridà la spada), spade a terra e scritte
execute as @a[tag=disarm.guard] at @s run function arenaproject:skills/list/utility/disarm/tick
execute as @e[type=item_display,tag=disarm.blade] at @s run function arenaproject:skills/list/utility/disarm/guard/tick with entity @s data
execute as @a[scores={ap.effect.disarmed=0..}] at @s run function arenaproject:effects/disarm/tick
execute as @e[type=item_display,tag=disarm.sword] at @s run function arenaproject:effects/disarm/sword/tick with entity @s data
execute as @e[type=text_display,tag=disarm.label] run function arenaproject:effects/disarm/sword/label_check

# Rampino: gancio (volo, attesa, lancio), nodi della corda, velocità del premio
execute as @e[type=marker,tag=grapple.hook] at @s run function arenaproject:skills/list/utility/grapple/hook/tick with entity @s data
execute as @e[type=bat,tag=grapple.node] run function arenaproject:skills/list/utility/grapple/rope/tick with entity @s data
execute as @a[scores={ap.grapple.boost=0..}] run function arenaproject:skills/list/utility/grapple/reward/tick

# Ragno madre (l'evocazione è la hitbox, il ragno la segue) e melodia della sua morte
execute as @e[type=interaction,tag=broodmother.summon] at @s run function arenaproject:skills/list/ultimate/broodmother/tick
execute as @e[type=marker,tag=broodmother.dirge] at @s run function arenaproject:skills/list/ultimate/broodmother/dirge

# Catena vampirica
execute as @e[type=marker,tag=vampiric_chain.marker,tag=ready] at @s run function arenaproject:skills/list/support/vampiric_chain/tick with entity @s data

# Distributore rigenerativo
# (l'evocazione è la hitbox: il tick gira al centro del dispenser, 0.3 sopra)
execute as @e[type=interaction,tag=regen_dispenser.summon] at @s positioned ~ ~0.3 ~ run function arenaproject:skills/list/support/regen_dispenser/tick with entity @s data
execute as @e[type=item,tag=regen_dispenser.projectile] at @s run function arenaproject:skills/list/support/regen_dispenser/projectile_tick with entity @s data

# Portale: prima il proprietario (durata e chiusura), poi la grafica
execute as @a[tag=portal.active] at @s run function arenaproject:skills/list/support/portal/tick
execute as @e[type=marker,tag=portal.marker] at @s run function arenaproject:skills/list/support/portal/visual with entity @s data

# Armatura cactus: il proprietario, poi marker rimasti senza, pezzi che spuntano e spine in volo
execute as @a[tag=cactus_armor.active] at @s run function arenaproject:skills/list/ultimate/cactus_armor/tick
execute as @e[type=marker,tag=cactus_armor.marker] at @s run function arenaproject:skills/list/ultimate/cactus_armor/owner_check with entity @s data
execute as @e[type=block_display,tag=cactus_armor.seed,tag=cactus_armor.bud] run function arenaproject:skills/list/ultimate/cactus_armor/seed
execute as @e[type=block_display,tag=cactus_armor.flying] run function arenaproject:skills/list/ultimate/cactus_armor/flight

# Uovo di fenice (in fondo: una morte di questo tick conta subito per la rinascita)
execute as @e[type=interaction,tag=phoenix_egg.summon] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/tick with entity @s data
execute as @a[tag=phoenix_egg.rebirth] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/guard
