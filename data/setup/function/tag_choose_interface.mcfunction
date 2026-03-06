# 在聊天栏显示词条选择界面
tellraw @a "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"

# 难度选择
tellraw @a ["",{"text":"===============================难度选择===============================","color":"gold"}]

execute if score difficulty. sys matches 1 run tellraw @a ["",\
    {"text":" >【简单】< ","color":"dark_green",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 001"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":"  【普通】  ","color":"blue",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 002"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":"  【困难】  ","color":"dark_red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 003"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

execute if score difficulty. sys matches 2 run tellraw @a ["",\
    {"text":"  【简单】  ","color":"dark_green",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 001"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":" >【普通】< ","color":"blue",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 002"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":"  【困难】  ","color":"dark_red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 003"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

execute if score difficulty. sys matches 3 run tellraw @a ["",\
    {"text":"  【简单】  ","color":"dark_green",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 001"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":"  【普通】  ","color":"blue",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 002"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":" >【困难】< ","color":"dark_red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 003"},\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

# 词条选择
tellraw @a ["",{"text":"===============================词条选择===============================","color":"gold"}]

# 固有词条
tellraw @a ["",{"text":"- 固有词条 ","color":"dark_gray"},\
    {"text":" 【崩解】 ","color":"dark_gray",\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s清除脚下方块","color":"gray"}]}}]

# 指标集 虚无 1 2
tellraw @a ["",{"text":"- 核心指标集 ","color":"dark_red"},\
    {"text":"【虚无】","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"世界将逐渐瓦解（组合bonus 5'）","color":"gray"}]}}]

execute if score 1 tagchosen matches 0 if score 2 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 101"},\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块（5'，未选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 201"},\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块（10'，未选择）","color":"gray"}]}}]

execute if score 1 tagchosen matches 1 if score 2 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 100"},\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块（5'，已选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 201"},\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块（10'，未选择）","color":"gray"}]}}]

execute if score 1 tagchosen matches 0 if score 2 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 101"},\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块（5'，未选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 200"},\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块（10'，已选择）","color":"gray"}]}}]

execute if score 1 tagchosen matches 1 if score 2 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 100"},\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块（5'，已选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 200"},\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块（10'，已选择）","color":"gray"}]}}]

# 指标集 末路 3 4
tellraw @a ["",{"text":"- 核心指标集 ","color":"dark_red"},\
    {"text":"【末路】","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"末地将变得凶险（组合bonus 20'）","color":"gray"}]}}]

execute if score 3 tagchosen matches 0 if score 4 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 301"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除（10'，未选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 401"},\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨（10'，未选择）","color":"gray"}]}}]

execute if score 3 tagchosen matches 1 if score 4 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 300"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除（10'，已选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 401"},\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨（10'，未选择）","color":"gray"}]}}]

execute if score 3 tagchosen matches 0 if score 4 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 301"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除（10'，未选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 400"},\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨（10'，已选择）","color":"gray"}]}}]

execute if score 3 tagchosen matches 1 if score 4 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 300"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除（10'，已选择）","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 400"},\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨（10'，已选择）","color":"gray"}]}}]

# 试炼词条
tellraw @a ["",{"text":"- 指标集 ","color":"dark_purple"},\
    {"text":"【试炼】","color":"dark_purple",\
    "hover_event":{"action":"show_text","value":[{"text":"难度愈加险峻","color":"gray"}]}}]

# 5
execute if score 5 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【枷锁】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 501"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身永久获得缓慢2，挖掘疲劳1（10'，未选择）","color":"gray"}]}}]
execute if score 5 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【枷锁】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 500"},\
    "hover_event":{"action":"show_text","value":[{"text":"自身永久获得缓慢2，挖掘疲劳1（10'，已选择）","color":"gray"}]}}]

# 6
execute if score 6 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【消亡】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 601"},\
    "hover_event":{"action":"show_text","value":[{"text":"每1s随机清除背包（不含快捷栏、副手、装备栏）内一格物品（10'，未选择）","color":"gray"}]}}]
execute if score 6 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【消亡】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 600"},\
    "hover_event":{"action":"show_text","value":[{"text":"每1s随机清除背包（不含快捷栏、副手、装备栏）内一格物品（10'，已选择）","color":"gray"}]}}]

# 7
execute if score 7 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【反爆破】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 701"},\
    "hover_event":{"action":"show_text","value":[{"text":"床在获得时将被清除（10'，未选择）","color":"gray"}]}}]
execute if score 7 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【反爆破】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 700"},\
    "hover_event":{"action":"show_text","value":[{"text":"床在获得时将被清除（10'，已选择）","color":"gray"}]}}]

# 8
execute if score 8 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 801"},\
    "hover_event":{"action":"show_text","value":[{"text":"剑、斧在获得时将被清除（10'，未选择）","color":"gray"}]}},\
    {"text":"【反武装β】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 802"},\
    "hover_event":{"action":"show_text","value":[{"text":"弓、弩在获得时将被清除（10'，未选择）","color":"gray"}]}}]

execute if score 8 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 800"},\
    "hover_event":{"action":"show_text","value":[{"text":"剑、斧在获得时将被清除（10'，已选择）","color":"gray"}]}},\
    {"text":"【反武装β】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 802"},\
    "hover_event":{"action":"show_text","value":[{"text":"弓、弩在获得时将被清除（10'，未选择）","color":"gray"}]}}]

execute if score 8 tagchosen matches 2 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"aqua",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 801"},\
    "hover_event":{"action":"show_text","value":[{"text":"剑、斧在获得时将被清除（10'，未选择）","color":"gray"}]}},\
    {"text":"【反武装β】","color":"red",\
    "click_event":{"action":"run_command","command":"trigger choosetag set 800"},\
    "hover_event":{"action":"show_text","value":[{"text":"弓、弩在获得时将被清除（10'，已选择）","color":"gray"}]}}]


tellraw @a ["",{"text":"=======================================================================","color":"gold"}]

# 更新词条总分
scoreboard players set totalscore. sys 0
scoreboard players operation totalscore. sys += 0 tagscore
execute if score 1 tagchosen matches 1 run scoreboard players operation totalscore. sys += 1 tagscore
execute if score 2 tagchosen matches 1 run scoreboard players operation totalscore. sys += 2 tagscore
execute if score 1 tagchosen matches 1 if score 2 tagchosen matches 1 run scoreboard players operation totalscore. sys += b12 tagscore
execute if score 3 tagchosen matches 1 run scoreboard players operation totalscore. sys += 3 tagscore
execute if score 4 tagchosen matches 1 run scoreboard players operation totalscore. sys += 4 tagscore
execute if score 3 tagchosen matches 1 if score 4 tagchosen matches 1 run scoreboard players operation totalscore. sys += b34 tagscore
execute if score 5 tagchosen matches 1 run scoreboard players operation totalscore. sys += 5 tagscore
execute if score 6 tagchosen matches 1 run scoreboard players operation totalscore. sys += 6 tagscore
execute if score 7 tagchosen matches 1 run scoreboard players operation totalscore. sys += 7 tagscore
execute if score 8 tagchosen matches 1.. run scoreboard players operation totalscore. sys += 8 tagscore

execute if score difficulty. sys matches 1 run scoreboard players operation totalscore. sys *= easy tagscore
execute if score difficulty. sys matches 2 run scoreboard players operation totalscore. sys *= normal-mul tagscore
execute if score difficulty. sys matches 2 run scoreboard players operation totalscore. sys /= normal-div tagscore
execute if score difficulty. sys matches 3 run scoreboard players operation totalscore. sys *= hard-mul tagscore
execute if score difficulty. sys matches 3 run scoreboard players operation totalscore. sys /= hard-div tagscore

tellraw @a [{"text":"当前分数: ","color":"red"},{"score":{"name": "totalscore.","objective": "sys"},"color":"yellow"},\
    {"text":"【开始游戏】","color":"green","click_event":{"action":"run_command","command":"trigger choosetag set 9999"}}]