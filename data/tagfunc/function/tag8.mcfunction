# 反武装α/β：剑、斧/弓、弩在获得时将被清除
# alpha
execute if score 8 tagchosen matches 1 run clear @a #minecraft:swords
execute if score 8 tagchosen matches 1 run clear @a #minecraft:axes
# beta
execute if score 8 tagchosen matches 2 run clear @a #minecraft:enchantable/bow
execute if score 8 tagchosen matches 2 run clear @a #minecraft:enchantable/crossbow