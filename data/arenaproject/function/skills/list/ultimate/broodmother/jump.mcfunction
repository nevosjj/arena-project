####################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/rest ##
## Esecutore e posizione: l'evocazione a terra                    ##
## Macro: i suoi data (jumpMotion, jumpPitch, scale)              ##
## Salto a potenza fissa VERSO il bersaglio: conta solo la        ##
## direzione, non è detto che ci arrivi. jumpPitch = gradi        ##
## sopra la linea di mira (negativo = più in alto).               ##
## In volo il ragno è un proiettile (respinto dal Tornado).       ##
## Nessun nemico: riprova fra mezzo secondo                       ##
####################################################################

execute unless function arenaproject:skills/list/ultimate/broodmother/aim run return run scoreboard players set @s ap.counter.ultimate 10

# Dimensione vera: il ragno nasce piccolo (broodmother/spider), crescendo il gioco lo sposta fuori dai muri
$attribute @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1] minecraft:scale base set $(scale)

# Direzione (sulla hitbox). Bersaglio più in basso: conta solo l'orizzontale, altrimenti si sparerebbe contro il pavimento.
# Bersaglio quasi sopra (oltre 60 gradi): mira diretta, altrimenti si ribalterebbe all'indietro
execute facing entity @a[tag=broodmother.aim,limit=1] feet run rotate @s ~ ~
execute if entity @s[x_rotation=0..90] rotated as @s run rotate @s ~ 0
$execute if entity @s[x_rotation=-60..0] rotated as @s run rotate @s ~ ~$(jumpPitch)

# Salto
$execute rotated as @s run function arenaproject:skills/list/ultimate/broodmother/launch {motion:$(jumpMotion)}
tag @a[tag=broodmother.aim] remove broodmother.aim

# Può colpire una volta
tag @s add broodmother.armed
tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] add projectile

# Feedback sonoro
playsound entity.spider.step hostile @a ~ ~ ~ 0.3
