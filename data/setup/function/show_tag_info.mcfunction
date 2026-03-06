tellraw @a "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"

tellraw @a ["",{"text":"===============================当前难度===============================","color":"gold"}]

execute if score difficulty. sys matches 1 run tellraw @a ["",\
    {"text":" >【简单】< ","color":"dark_green",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":"  【普通】  ","color":"blue",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":"  【困难】  ","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

execute if score difficulty. sys matches 2 run tellraw @a ["",\
    {"text":"  【简单】  ","color":"dark_green",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":" >【普通】< ","color":"blue",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":"  【困难】  ","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

execute if score difficulty. sys matches 3 run tellraw @a ["",\
    {"text":"  【简单】  ","color":"dark_green",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1x","color":"gray"}]}},\
    {"text":"  【普通】  ","color":"blue",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.2x","color":"gray"}]}},\
    {"text":" >【困难】< ","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"分数倍率1.5x","color":"gray"}]}}]

# 词条选择
tellraw @a ["",{"text":"===============================已选词条===============================","color":"gold"}]

# 固有词条
tellraw @a ["",{"text":"- 固有词条 ","color":"dark_gray"},\
    {"text":"【崩解】","color":"dark_gray",\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s清除脚下方块","color":"gray"}]}}]

# 指标集 虚无
tellraw @a ["",{"text":"- 核心指标集 ","color":"dark_red"},\
    {"text":"【虚无】","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"世界将逐渐瓦解","color":"gray"}]}}]

execute if score 1 tagchosen matches 0 if score 2 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 1 tagchosen matches 1 if score 2 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 1 tagchosen matches 0 if score 2 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块","color":"gray"}]}}]

execute if score 1 tagchosen matches 1 if score 2 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【失衡】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"每0.5s额外清除自身所在方块","color":"gray"}]}},\
    "  ",\
    {"text":"【裂隙】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"在区块持续停留15s后将清除所在区块","color":"gray"}]}}]

# 指标集 末路
tellraw @a ["",{"text":"- 核心指标集 ","color":"dark_red"},\
    {"text":"【末路】","color":"dark_red",\
    "hover_event":{"action":"show_text","value":[{"text":"末地将变得凶险","color":"gray"}]}}]

execute if score 3 tagchosen matches 0 if score 4 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 3 tagchosen matches 1 if score 4 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 3 tagchosen matches 0 if score 4 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨","color":"gray"}]}}]

execute if score 3 tagchosen matches 1 if score 4 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【蒸发】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"自身4格范围内的水方块将会被清除","color":"gray"}]}},\
    "  ",\
    {"text":"【激怒-末影人】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"末影人将会直接对玩家产生仇恨","color":"gray"}]}}]

# 试炼词条
tellraw @a ["",{"text":"- 指标集 ","color":"dark_purple"},\
    {"text":"【试炼】","color":"dark_purple",\
    "hover_event":{"action":"show_text","value":[{"text":"难度愈加险峻","color":"gray"}]}}]

# 5
execute if score 5 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【枷锁】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]
execute if score 5 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【枷锁】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"自身永久获得缓慢2，挖掘疲劳1","color":"gray"}]}}]

# 6
execute if score 6 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【消亡】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]
execute if score 6 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【消亡】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"每1s随机清除背包（不含快捷栏、副手、装备栏）内一格物品","color":"gray"}]}}]

# 7
execute if score 7 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【反爆破】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]
execute if score 7 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【反爆破】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"床在获得时将被清除","color":"gray"}]}}]

# 8
execute if score 8 tagchosen matches 0 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    {"text":"【反武装β】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 8 tagchosen matches 1 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"剑、斧在获得时将被清除","color":"gray"}]}},\
    {"text":"【反武装β】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}}]

execute if score 8 tagchosen matches 2 run tellraw @a ["  ",\
    {"text":"【反武装α】","color":"aqua",\
    "hover_event":{"action":"show_text","value":[{"text":"未选择","color":"gray"}]}},\
    {"text":"【反武装β】","color":"red",\
    "hover_event":{"action":"show_text","value":[{"text":"弓、弩在获得时将被清除","color":"gray"}]}}]

tellraw @a ["",{"text":"=======================================================================","color":"gold"}]

tellraw @a [{"text":"当前分数: ","color":"red"},{"score":{"name": "totalscore.","objective": "sys"},"color":"yellow"}]