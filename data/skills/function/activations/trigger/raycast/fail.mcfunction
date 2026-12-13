$scoreboard players set @a[limit=1,sort=nearest,tag=$(skillTYPE_txt).condition.user_$(ID)] ap.condition.$(skillTYPE_txt) 2
$tag @p[tag=$(skillTYPE_txt).condition.user_$(ID)] remove $(skillTYPE_txt).condition.user_$(ID)
kill @s