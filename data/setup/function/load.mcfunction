scoreboard objectives add sys dummy
# 首次进入且未开始游戏时才初始化
execute unless score gamestate. sys matches 1.. run function setup:init
# 游戏已开始后退出，后续进入时显示词条信息
execute if score gamestate. sys matches 1.. run function setup:show_tag_info
execute if score gamestate. sys matches 1.. run scoreboard players set clearblock timer 0