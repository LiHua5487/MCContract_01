# 更新游戏状态
scoreboard players set gamestate. sys 2

# 重置玩家状态
gamemode adventure @a
effect clear @a
tp @a ~ 302 ~
execute as @a at @s run fill ~-16 300 ~-16 ~16 300 ~16 glass

# 显示失败信息
title @a title {"text":"作战失败","color":"red"}
title @a subtitle [{"text":"当前合约分数: ","color":"yellow"},{"score":{"name": "totalscore.","objective": "sys"},"color":"yellow"}]