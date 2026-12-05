##########################################################
## Chiamata da selection:npc/place                      ##
## Posizione: dove sta l'NPC                            ##
## Macro: selection:npc (rotation)                      ##
## Mannequin con skin (profilo completo: id, name e     ##
## textures firmate, niente richieste a Mojang)         ##
## e interaction appena più grande che lo contiene      ##
##########################################################

$summon mannequin ~ ~ ~ {Tags:["selection.npc"],Rotation:$(rotation),Invulnerable:1b,Silent:1b,immovable:1b,\
    CustomName:{text:"Selezione abilità",color:"gold",bold:true},CustomNameVisible:1b,\
    description:{text:"Clicca per scegliere",color:"gray"},\
    profile:{id:[I;-1145324613,1515870810,-1431655766,286331153],name:"abp_selection",properties:[{name:"textures",\
        value:"ewogICJ0aW1lc3RhbXAiIDogMTc1OTgxMjcyODYxNCwKICAicHJvZmlsZUlkIiA6ICJmZDIwMGYwMDE4OTI0NzgxODI5OWIzZjE5Yzc4Y2E3MSIsCiAgInByb2ZpbGVOYW1lIiA6ICJ0dXNnIiwKICAic2lnbmF0dXJlUmVxdWlyZWQiIDogdHJ1ZSwKICAidGV4dHVyZXMiIDogewogICAgIlNLSU4iIDogewogICAgICAidXJsIiA6ICJodHRwOi8vdGV4dHVyZXMubWluZWNyYWZ0Lm5ldC90ZXh0dXJlLzU3YjlhZjVmZDU1OTI2NDZhNjVjN2VjMTI4ZGFjNjY4YTZmOTYyZjhjYWE2NzViOWIyNTNkZmE3MDc0ZjY5NTgiCiAgICB9CiAgfQp9",\
        signature:"B3oYNKBO6Wvt2rcya9V6fUI9mdSCBvRFh9fn4WFeu9aEShemblso6HhH7KMMuQWNIPMeoRtc6m9J3i0xGAtjEdtsRXRJc+C4K5O5MrePk7pDMN9o9iy2Zz+LHf8CjCFmCPPy453RY9h5CbmFb+yt1MpkUe1cesrg5CWXPhW15PzLgxWWiHabuqhBX5Pvqy973xwpFqd/tFvB507HWFyBg2HgCoA3tRNjiL0bd4lhO5saKTKgoYxcMwWpcTPIoOzX87gHTtw8sPPj8NQ11cnDoqEzC3e4x9iRfWsRDu/YEh/vqk6Zd/maTsf8xfY8PHrU+hdwIK0bbnYX6/2SsKE6Ntqvx7kSdcpgweoy0gFh9meSOVITLz2GNJtHsZiYB/GDPh4un/C/pJTr3La3HivMa3o8MrDqtut8JYlUEwpANwODhlm5HR7Yj4jqET6Z/+OoqPiBELqQmvk2vwuqRvfjjAQppVM1B3qEvu4q+5uEAHlyjLUE0yVwU9SWBC2Lv3J0nQE3OSyWlGbuOK4FsWGRoiXZuJJgBm16w2SoREM2OCTZZ3X4QkOZmG7zonBEWTr2Ru+Ko7r7NkM48FRDSMJAiLTrVtCUlr/q2KHWnTmXC1LA+74SJf3YnesdUdLqEvLJ7JiLoU9hfy2eYzrwUSY8vgXXVqhf8tTS77HEK6OSzSw="}]}}

summon interaction ~ ~ ~ {Tags:["selection.npc"],width:0.8f,height:2.0f,response:1b}
