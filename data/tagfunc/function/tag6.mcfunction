# 6 消亡：每1s随机清除背包（除快捷栏、副手、装备栏）内一格物品
scoreboard players set clearinventory timer 0
execute as @a at @s run function tagfunc:clear_slot
