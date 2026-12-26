######################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/burst ##
## Posizione: il caster                                             ##
## Macro: length (lunghezza delle spine, dai danni accumulati)      ##
## 15 spine in tre giri da 5, sfalsati: partono al tick dopo        ##
## (cactus_armor/flight)                                            ##
######################################################################

$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:0,y:0.62,z:0.247,qx:0.777,qw:0.629,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:72,y:0.62,z:0.247,qx:0.777,qw:0.629,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:144,y:0.62,z:0.247,qx:0.777,qw:0.629,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:216,y:0.62,z:0.247,qx:0.777,qw:0.629,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:288,y:0.62,z:0.247,qx:0.777,qw:0.629,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:24,y:0.975,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:96,y:0.975,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:168,y:0.975,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:240,y:0.975,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:312,y:0.975,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:48,y:1.275,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:120,y:1.275,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:192,y:1.275,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:264,y:1.275,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
$function arenaproject:skills/list/ultimate/cactus_armor/spine {yaw:336,y:1.275,z:0.2,qx:0.7071,qw:0.7071,length:$(length)}
scoreboard players set @e[type=block_display,tag=cactus_armor.new] ap.animation 9
tag @e[type=block_display,tag=cactus_armor.new] remove cactus_armor.new
