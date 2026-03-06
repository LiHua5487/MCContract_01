# 4 激怒-末影人：末影人将会直接对玩家产生仇恨
execute as @e[type=enderman,nbt=!{AngryAt:[I;]}] at @s if entity @p[distance=..16] run data modify entity @s AngryAt set from entity @p UUID