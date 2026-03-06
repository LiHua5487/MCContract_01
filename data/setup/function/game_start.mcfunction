# 更新游戏状态
scoreboard players set gamestate. sys 1

# 设置难度
execute if score difficulty. sys matches 1 run difficulty easy
execute if score difficulty. sys matches 2 run difficulty normal
execute if score difficulty. sys matches 3 run difficulty hard

# 显示开始标题与词条信息
execute as @a if score @s choosetag matches 9999 run title @a times 10 100 10
execute as @a if score @s choosetag matches 9999 run title @a title {"text":"作战开始","color":"red"}
execute as @a if score @s choosetag matches 9999 run title @a subtitle [{"text":"合约分数: ","color":"yellow"},{"score":{"name": "totalscore.","objective": "sys"},"color":"yellow"}]
execute as @a if score @s choosetag matches 9999 run function setup:show_tag_info
execute as @a if score @s choosetag matches 9999 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1 1 1

# 初始化世界与玩家状态
gamerule doDaylightCycle true
gamemode survival @a
effect clear @a
effect give @a minecraft:night_vision infinite 0 true
kill @e[type=armor_stand,tag=spawn_lock]
execute as @r at @s run setworldspawn ~ ~ ~