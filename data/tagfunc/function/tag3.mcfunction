# 3 蒸发：自身4格范围内的水方块将会被清除（含水方块不会处理，所以不管了）
# 当玩家y坐标过低，会有一部分范围处于虚空，即世界之外，此时无法执行fill指令
execute at @a run fill ~-4 ~3 ~-4 ~4 ~4 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~2 ~-4 ~4 ~3 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~1 ~-4 ~4 ~2 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~ ~-4 ~4 ~1 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~-1 ~-4 ~4 ~ ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~-3 ~-4 ~4 ~-2 ~4 minecraft:air replace minecraft:water
execute at @a run fill ~-4 ~-4 ~-4 ~4 ~-3 ~4 minecraft:air replace minecraft:water
