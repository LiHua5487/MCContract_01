# 更新游戏状态
scoreboard players set gamestate. sys 2

# 显示胜利信息
title @a title {"text":"作战成功","color":"green"}
title @a subtitle [{"text":"当前合约分数: ","color":"yellow"},{"score":{"name": "totalscore.","objective": "sys"},"color":"yellow"}]
