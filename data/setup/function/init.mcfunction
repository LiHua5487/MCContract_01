gamerule commandBlockOutput false
gamerule sendCommandFeedback false
gamerule doImmediateRespawn true
gamerule doDaylightCycle false
time set day

defaultgamemode adventure
gamemode adventure @a
effect clear @a
effect give @a minecraft:resistance infinite 255 true
effect give @a minecraft:slowness infinite 255 true
effect give @a minecraft:night_vision infinite 0 true
# 传送到地表
execute as @a at @s run spreadplayers ~ ~ 5 1 false @s
# # 用盔甲架记录玩家初始位置
# execute as @a at @s run summon armor_stand ~ ~ ~ {\
#     Tags:["spawn_lock"],\
#     Marker:1b,\
#     Invisible:1b,\
#     Invulnerable:1b,\
#     NoGravity:1b,\
#     Silent:1b,\
#     Small:1b}

# ===清除所有计分板===
scoreboard objectives remove choosetag
scoreboard objectives remove tagchosen
scoreboard objectives remove sys
scoreboard objectives remove tagscore
scoreboard objectives remove timer
scoreboard objectives remove randn
scoreboard objectives remove chunk_x
scoreboard objectives remove chunk_z
scoreboard objectives remove current_chunk_x
scoreboard objectives remove current_chunk_z
scoreboard objectives remove stay_time_tick
scoreboard objectives remove stay_time_countdown
scoreboard objectives remove temp_offset_x
scoreboard objectives remove temp_offset_z
scoreboard objectives remove const
scoreboard objectives remove death_count

# ===重新设置计分板===

# choosetag 用于触发选择词条的指令，tagchosen 用于记录玩家选择的词条
scoreboard objectives add choosetag trigger
scoreboard objectives add tagchosen dummy
# 用伪玩家 1 2 ... 代表词条编号，初始值为0，表示未选择；1 2 ... 表示选择状态
scoreboard players set 1 tagchosen 0
scoreboard players set 2 tagchosen 0
scoreboard players set 3 tagchosen 0
scoreboard players set 4 tagchosen 0
scoreboard players set 5 tagchosen 0
scoreboard players set 6 tagchosen 0
scoreboard players set 7 tagchosen 0
scoreboard players set 8 tagchosen 0

# sys 表示系统变量，伪玩家名 "{variable}." 表示具体变量名
scoreboard objectives add sys dummy
scoreboard players set gamestate. sys 0
scoreboard players set totalscore. sys 0
scoreboard players set difficulty. sys 1
difficulty easy
scoreboard players set alive_players. sys 1

# 难度系数，各词条分数与组合bonus，词条0为固有词条
scoreboard objectives add tagscore dummy
scoreboard players set easy tagscore 1
scoreboard players set normal-mul tagscore 6
scoreboard players set normal-div tagscore 5
scoreboard players set hard-mul tagscore 3
scoreboard players set hard-div tagscore 2

scoreboard players set 0 tagscore 0
scoreboard players set 1 tagscore 5
scoreboard players set 2 tagscore 10
scoreboard players set b12 tagscore 5
scoreboard players set 3 tagscore 10
scoreboard players set 4 tagscore 10
scoreboard players set b34 tagscore 20
scoreboard players set 5 tagscore 10
scoreboard players set 6 tagscore 10
scoreboard players set 7 tagscore 10
scoreboard players set 8 tagscore 10

function setup:tag_choose_interface

# 计时器
scoreboard objectives add timer dummy
# 留出1s缓冲时间
scoreboard players set clearblock timer -20
scoreboard players set clearinventory timer 0

# 随机数
scoreboard objectives add randn dummy

# 区块坐标
scoreboard objectives add chunk_x dummy
scoreboard objectives add chunk_z dummy
scoreboard objectives add current_chunk_x dummy
scoreboard objectives add current_chunk_z dummy
scoreboard objectives add stay_time_tick dummy
scoreboard objectives add stay_time_countdown dummy
scoreboard players set @a chunk_x 0
scoreboard players set @a chunk_z 0
scoreboard players set @a current_chunk_x 0
scoreboard players set @a current_chunk_z 0
scoreboard players set @a stay_time_tick 0
scoreboard players set @a stay_time_countdown 15

# 用于计算区块位置
scoreboard objectives add temp_offset_x dummy
scoreboard objectives add temp_offset_z dummy

# 常量
scoreboard objectives add const dummy
scoreboard players set 16 const 16

# 清理可能残留的storage
data remove storage minecraft:temp Pos

# 记录存活玩家
scoreboard objectives add death_count deathCount
scoreboard players set @a death_count 0
tag @a add alive
