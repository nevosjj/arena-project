##########################################################
## Chiamata da arenaproject:match/intro/tick            ##
## Esecutore e posizione: chi è sullo stand (giocatori  ##
## e spettatori), sentita solo da lui                   ##
## Fanfara di "Ecco gli sfidanti..." (56 tick, Re       ##
## minore), cupa e tesa: battito del cuore che          ##
## accelera, quinta vuota, Mi bemolle, accordo          ##
## diminuito, tremolo La-Si bemolle con rullante che    ##
## cresce, un attimo di silenzio, colpo finale.         ##
## Copia per la lobby: nevlobby:melody/songs/challenge  ##
## Si fa partire con ap.melody.intro = 0                ##
## Pitch: Do# 0.749, Re 0.794, Mib 0.841, Mi 0.891,     ##
## Fa 0.944, Sol 1.059, La 1.189, Sib 1.260, Re 1.587   ##
##########################################################

scoreboard players add @s ap.melody.intro 1

# Battito del cuore: tum (warden e tamburo grave) e tum più piano, sempre più vicini (12, 10, 8, 6, 5, 4 tick)
execute if score @s ap.melody.intro matches 1 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 4 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 13 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.0
execute if score @s ap.melody.intro matches 13 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 16 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 23 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.05
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 26 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 31 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.1
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 33 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 37 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.15
execute if score @s ap.melody.intro matches 37 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 39 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 42 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.2
execute if score @s ap.melody.intro matches 42 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 44 run playsound block.note_block.basedrum voice @s ~ ~ ~ 0.6 0.5
execute if score @s ap.melody.intro matches 46 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 1.25
execute if score @s ap.melody.intro matches 46 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5

# Re: quinta vuota (Re, La) con basso e didgeridoo
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 0.8 0.794
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.794
execute if score @s ap.melody.intro matches 1 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.189

# Mi bemolle, mezzo tono sopra: Mib e Sib
execute if score @s ap.melody.intro matches 13 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.841
execute if score @s ap.melody.intro matches 13 run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 0.8 0.841
execute if score @s ap.melody.intro matches 13 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.841
execute if score @s ap.melody.intro matches 13 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.260

# Re minore: Re, Fa, La
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 0.8 0.794
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.794
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.944
execute if score @s ap.melody.intro matches 23 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.189

# Do# diminuito: Do#, Mi, Sol
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.749
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 0.8 0.749
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.749
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 0.891
execute if score @s ap.melody.intro matches 31 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.059

# Tremolo La, Sib a ogni tick, con il rullante che cresce
execute if score @s ap.melody.intro matches 37 run playsound block.note_block.harp voice @s ~ ~ ~ 0.7 1.189
execute if score @s ap.melody.intro matches 38 run playsound block.note_block.harp voice @s ~ ~ ~ 0.7 1.260
execute if score @s ap.melody.intro matches 39 run playsound block.note_block.harp voice @s ~ ~ ~ 0.7 1.189
execute if score @s ap.melody.intro matches 40 run playsound block.note_block.harp voice @s ~ ~ ~ 0.75 1.260
execute if score @s ap.melody.intro matches 41 run playsound block.note_block.harp voice @s ~ ~ ~ 0.75 1.189
execute if score @s ap.melody.intro matches 42 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.260
execute if score @s ap.melody.intro matches 43 run playsound block.note_block.harp voice @s ~ ~ ~ 0.8 1.189
execute if score @s ap.melody.intro matches 44 run playsound block.note_block.harp voice @s ~ ~ ~ 0.9 1.260
execute if score @s ap.melody.intro matches 45 run playsound block.note_block.harp voice @s ~ ~ ~ 0.9 1.189
execute if score @s ap.melody.intro matches 46 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.260
execute if score @s ap.melody.intro matches 47 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 37..38 run playsound block.note_block.snare voice @s ~ ~ ~ 0.3 1.0
execute if score @s ap.melody.intro matches 39..40 run playsound block.note_block.snare voice @s ~ ~ ~ 0.45 1.0
execute if score @s ap.melody.intro matches 41..42 run playsound block.note_block.snare voice @s ~ ~ ~ 0.6 1.0
execute if score @s ap.melody.intro matches 43..44 run playsound block.note_block.snare voice @s ~ ~ ~ 0.75 1.0
execute if score @s ap.melody.intro matches 45..47 run playsound block.note_block.snare voice @s ~ ~ ~ 0.9 1.0

# 48 e 49: silenzio. Colpo finale in Re minore: tamburo, basso, didgeridoo, arpa, campana e tuono
execute if score @s ap.melody.intro matches 50 run playsound entity.warden.heartbeat voice @s ~ ~ ~ 1 0.9
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.basedrum voice @s ~ ~ ~ 1 0.5
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.bass voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.didgeridoo voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.794
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.harp voice @s ~ ~ ~ 1 0.944
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.189
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.harp voice @s ~ ~ ~ 1 1.587
execute if score @s ap.melody.intro matches 50 run playsound block.note_block.bell voice @s ~ ~ ~ 0.8 1.587
execute if score @s ap.melody.intro matches 50 run playsound item.trident.thunder voice @s ~ ~ ~ 0.5 1.0
execute if score @s ap.melody.intro matches 54 run playsound block.note_block.bass voice @s ~ ~ ~ 0.7 0.794
execute if score @s ap.melody.intro matches 56.. run scoreboard players reset @s ap.melody.intro
