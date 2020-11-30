# Je nach dem wo sich ein Befehlsblock befindet, wird der Rüstungsständer in diese Richtung teleportiert.
execute if block ~ ~ ~1 minecraft:air if block ~ ~ ~3 minecraft:command_block run teleport @s ~ ~ ~3
execute if block ~-1 ~ ~ minecraft:air if block ~-3 ~ ~ minecraft:command_block run teleport @s ~-3 ~ ~
execute if block ~ ~ ~-1 minecraft:air if block ~ ~ ~-3 minecraft:command_block run teleport @s ~ ~ ~-3
execute if block ~1 ~ ~ minecraft:air if block ~3 ~ ~ minecraft:command_block run teleport @s ~3 ~ ~
execute if block ~ ~-1 ~ minecraft:air if block ~ ~-4 ~ minecraft:command_block run teleport @s ~ ~-4 ~
execute if block ~ ~2 ~ minecraft:air if block ~ ~4 ~ minecraft:command_block run teleport @s ~ ~4 ~

# Anschließend wird der Befehlsblock durch Luft ersetzt.
setblock ~ ~ ~ minecraft:air replace
