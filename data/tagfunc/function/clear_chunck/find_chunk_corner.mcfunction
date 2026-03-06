# 计算区块起点坐标
# 计算X方向偏移
execute store result score @s temp_offset_x run data get entity @s Pos[0]
scoreboard players operation @s temp_offset_x %= 16 const

# 计算Z方向偏移
execute store result score @s temp_offset_z run data get entity @s Pos[2]
scoreboard players operation @s temp_offset_z %= 16 const

# 将偏移值存入storage供宏函数使用
execute store result storage minecraft:temp Pos.x int 1 run scoreboard players get @s temp_offset_x
execute store result storage minecraft:temp Pos.z int 1 run scoreboard players get @s temp_offset_z

# 调用宏函数在区块起点放置标记
function tagfunc:clear_chunck/place_marker with storage minecraft:temp Pos

# 清理记分板
scoreboard players reset @s temp_offset_x
scoreboard players reset @s temp_offset_z

# 自毁
kill @s