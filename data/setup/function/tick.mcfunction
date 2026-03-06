# ===游戏开始前===
# 启用词条选择界面
execute if score gamestate. sys matches 0 run scoreboard players enable @a choosetag
execute if score gamestate. sys matches 0 run function setup:tag_choose_func

# # 禁止玩家移动
# execute as @a at @s positioned as @e[type=armor_stand,tag=spawn_lock,limit=1,sort=nearest] run tp @s ~ ~ ~ ~ ~

# ===游戏进行中===
# 增加计时器
execute if score gamestate. sys matches 1 run scoreboard players add clearblock timer 1
execute if score gamestate. sys matches 1 run scoreboard players add clearinventory timer 1

# 词条效果
execute if score gamestate. sys matches 1 if score clearblock timer matches 10 run function tagfunc:tag01
execute if score gamestate. sys matches 1 if score 2 tagchosen matches 1 run function tagfunc:tag2
execute if score gamestate. sys matches 1 if score 3 tagchosen matches 1 run function tagfunc:tag3
execute if score gamestate. sys matches 1 if score 4 tagchosen matches 1 run function tagfunc:tag4
execute if score gamestate. sys matches 1 if score 5 tagchosen matches 1 run function tagfunc:tag5
execute if score gamestate. sys matches 1 if score 6 tagchosen matches 1 if score clearinventory timer matches 20 run function tagfunc:tag6
execute if score gamestate. sys matches 1 if score 7 tagchosen matches 1 run function tagfunc:tag7
execute if score gamestate. sys matches 1 if score 8 tagchosen matches 1.. run function tagfunc:tag8

# 检查胜利
execute if score gamestate. sys matches 1 run execute as @a[advancements={minecraft:end/kill_dragon=true}] run function setup:game_win

# 检查失败，玩家死后设为旁观者模式
execute if score gamestate. sys matches 1 run execute as @a[scores={death_count=1..},tag=alive] run gamemode spectator @s
execute if score gamestate. sys matches 1 run execute as @a[scores={death_count=1..},tag=alive] run tag @s remove alive
execute if score gamestate. sys matches 1 run execute store result score alive_players. sys if entity @a[gamemode=!spectator]
execute if score gamestate. sys matches 1 run execute if score alive_players. sys matches 0 run function setup:game_lose