# Je nach dem wo sich ein Befehlsblock befindet, wird der Rüstungsständer in diese Richtung teleportiert.
execute if block ~ ~ ~2 minecraft:cave_air if block ~ ~ ~4 minecraft:command_block run teleport @s ~ ~ ~4 0 0
execute if block ~-2 ~ ~ minecraft:cave_air if block ~-4 ~ ~ minecraft:command_block run teleport @s ~-4 ~ ~ 270 0
execute if block ~ ~ ~-2 minecraft:cave_air if block ~ ~ ~-4 minecraft:command_block run teleport @s ~ ~ ~-4 280 0
execute if block ~2 ~ ~ minecraft:cave_air if block ~4 ~ ~ minecraft:command_block run teleport @s ~4 ~ ~ 90 0
execute if block ~ ~-1 ~ minecraft:cave_air if block ~ ~-4 ~ minecraft:command_block run teleport @s ~ ~-4 ~ 0 0
execute if block ~ ~3 ~ minecraft:cave_air if block ~ ~4 ~ minecraft:command_block run teleport @s ~ ~4 ~ 0 0

# Anschließend wird der Befehlsblock durch Luft ersetzt.
setblock ~ ~ ~ minecraft:air replace

say abzweig
