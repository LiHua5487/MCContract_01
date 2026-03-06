# 0 崩解：每0.5s清除脚下方块
# 1 失衡：每0.5s额外清除自身所在方块
scoreboard players set clearblock timer 0
execute as @a at @s run setblock ~ ~-1 ~ air
execute as @a at @s if score 1 tagchosen matches 1 run setblock ~ ~ ~ air
