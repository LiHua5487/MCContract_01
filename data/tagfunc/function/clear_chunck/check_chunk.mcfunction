# 获取玩家当前区块坐标（区块坐标 = 方块坐标 // 16）
execute store result score @s current_chunk_x run data get entity @s Pos[0] 0.0625
execute store result score @s current_chunk_z run data get entity @s Pos[2] 0.0625

# 检查是否更换了区块
execute unless score @s current_chunk_x = @s chunk_x run scoreboard players set @s stay_time_tick 0
execute unless score @s current_chunk_z = @s chunk_z run scoreboard players set @s stay_time_tick 0
execute unless score @s current_chunk_x = @s chunk_x run scoreboard players set @s stay_time_countdown 15
execute unless score @s current_chunk_z = @s chunk_z run scoreboard players set @s stay_time_countdown 15

# 如果在同一区块，更新计时器
execute if score @s current_chunk_x = @s chunk_x if score @s current_chunk_z = @s chunk_z run scoreboard players add @s stay_time_tick 1
execute if score @s stay_time_tick matches 20.. run scoreboard players remove @s stay_time_countdown 1
execute if score @s stay_time_tick matches 20.. run scoreboard players set @s stay_time_tick 0

# 显示区块清除倒计时
execute as @a at @s run title @s actionbar [\
    {"text":"区块清除倒计时: ","color":"gold"},\
    {"score":{"name":"@s","objective":"stay_time_countdown"},"color":"red"},\
    {"text":" 秒","color":"gold"}]

# 更新记录的区块坐标
scoreboard players operation @s chunk_x = @s current_chunk_x
scoreboard players operation @s chunk_z = @s current_chunk_z

# 检测是否达到触发时间
execute if score @s stay_time_countdown matches 0 run function tagfunc:clear_chunck/trigger_clear_chunk