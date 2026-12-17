##########################################################
## Chiamata da arenaproject:lobby/setup (macro sulla    ##
## modalità) || arenaproject:data/modes/2v2             ##
## Valori di default della modalità 1v1, in             ##
## arenaproject:match_data mode. Quelli che il          ##
## master di una custom può cambiare sono dichiarati    ##
## anche in arenaproject:lobby/register (options): se   ##
## si cambia un default qui, va cambiato anche lì.      ##
## campTime: tick senza combattere prima di illuminarsi ##
## (arenaproject:match/anticamp/tick)                   ##
## overtimePoisonTicks: tick tra un colpo di veleno e   ##
## l'altro (arenaproject:match/overtime/poison_tick)    ##
## poisonDamage: danno al secondo dell'effetto Veleno   ##
## (arenaproject:effects/poison/pulse)                  ##
##########################################################

data modify storage arenaproject:match_data mode set value {\
    expGain:8,\
    expTimer:20,\
    expMelee:4,\
    comboXPhits:3,\
    comboXPgain:2,\
    comboDamage:10,\
    overtime:120,\
    overtimeDamage:33,\
    overtimePoison:2,\
    overtimePoisonMin:5,\
    overtimePoisonTicks:10,\
    poisonDamage:7,\
    campTime:200,\
    maxHealth:2000,\
    attack:10,\
    defense:0,\
    playerLives:2.0,\
    knockbackResistance:0.0,\
    regenPulse:10,\
    regenFrequency:4,\
    regenDrain:10,\
}