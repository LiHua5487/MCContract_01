# 执行难度选择
execute as @a if score @s choosetag matches 001 run scoreboard players set difficulty. sys 1
execute as @a if score @s choosetag matches 002 run scoreboard players set difficulty. sys 2
execute as @a if score @s choosetag matches 003 run scoreboard players set difficulty. sys 3


# 执行词条选择
execute as @a if score @s choosetag matches 100 run scoreboard players set 1 tagchosen 0
execute as @a if score @s choosetag matches 101 run scoreboard players set 1 tagchosen 1

execute as @a if score @s choosetag matches 200 run scoreboard players set 2 tagchosen 0
execute as @a if score @s choosetag matches 201 run scoreboard players set 2 tagchosen 1

execute as @a if score @s choosetag matches 300 run scoreboard players set 3 tagchosen 0
execute as @a if score @s choosetag matches 301 run scoreboard players set 3 tagchosen 1

execute as @a if score @s choosetag matches 400 run scoreboard players set 4 tagchosen 0
execute as @a if score @s choosetag matches 401 run scoreboard players set 4 tagchosen 1

execute as @a if score @s choosetag matches 500 run scoreboard players set 5 tagchosen 0
execute as @a if score @s choosetag matches 501 run scoreboard players set 5 tagchosen 1

execute as @a if score @s choosetag matches 600 run scoreboard players set 6 tagchosen 0
execute as @a if score @s choosetag matches 601 run scoreboard players set 6 tagchosen 1

execute as @a if score @s choosetag matches 700 run scoreboard players set 7 tagchosen 0
execute as @a if score @s choosetag matches 701 run scoreboard players set 7 tagchosen 1

execute as @a if score @s choosetag matches 800 run scoreboard players set 8 tagchosen 0
execute as @a if score @s choosetag matches 801 run scoreboard players set 8 tagchosen 1
execute as @a if score @s choosetag matches 802 run scoreboard players set 8 tagchosen 2


# 开始游戏
execute as @a if score @s choosetag matches 9999 run function setup:game_start
execute as @a if score @s choosetag matches 9999 run scoreboard players set @a choosetag 0


# 刷新词条选择界面
execute as @a if score @s choosetag matches 1.. run function setup:tag_choose_interface
execute as @a if score @s choosetag matches 1.. run scoreboard players enable @s choosetag
execute as @a if score @s choosetag matches 1.. run scoreboard players set @s choosetag 0