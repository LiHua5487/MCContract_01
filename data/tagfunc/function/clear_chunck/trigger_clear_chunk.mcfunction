# 清除玩家所在区块
# 区块范围：当前区块起点(x*16, z*16)到终点(x*16+15, z*16+15)
# Y范围：主世界[-64,319]，下界和末地[-64,255]
# 清除玩家所在区块（精确对齐版本）

# 在玩家位置生成定位盔甲架
execute at @s run summon armor_stand ~ ~ ~ {\
    Tags:["FindChunk"],\
    Marker:1b,\
    Invisible:1b,\
    Invulnerable:1b,\
    NoGravity:1b,\
    Silent:1b,\
    Small:1b}

# 让定位实体计算区块起点并放置标记
execute as @e[tag=FindChunk,distance=..1,limit=1] run function tagfunc:clear_chunck/find_chunk_corner

# 在标记位置执行清除
execute at @e[tag=ChunkMarker,limit=1] in minecraft:overworld run function tagfunc:clear_chunck/clear_chunk_overworld
execute at @e[tag=ChunkMarker,limit=1] in minecraft:the_nether run function tagfunc:clear_chunck/clear_chunk_nether
execute at @e[tag=ChunkMarker,limit=1] in minecraft:the_end run function tagfunc:clear_chunck/clear_chunk_end

# 清理临时实体
kill @e[tag=FindChunk]
kill @e[tag=ChunkMarker]

# 重置计时器
scoreboard players set @s stay_time_tick 0
scoreboard players set @s stay_time_countdown 15
