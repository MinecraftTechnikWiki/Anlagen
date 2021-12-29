# Besitzt der Markierer nicht das Etikett, wird nur eine Zwischenwand eingefügt.
execute if entity @s[tag=!EtiLaUIr.1Waende] run fill ^1 ^1 ^ ^1 ^3 ^-2 minecraft:air replace
execute if entity @s[tag=!EtiLaUIr.1Waende] run fill ^-1 ^1 ^ ^-1 ^3 ^-2 minecraft:air replace
execute if entity @s[tag=!EtiLaUIr.1Waende] run fill ^-1 ^ ^ ^1 ^ ^-2 minecraft:white_concrete replace
execute if entity @s[tag=!EtiLaUIr.1Waende] run fill ^ ^ ^ ^ ^3 ^-2 minecraft:quartz_block replace

# Besitzt er dagegen das Etikett, werden zwei Zwischenwände eingebaut.
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^2 ^1 ^ ^2 ^3 ^-2 minecraft:air replace
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^ ^1 ^2 ^ ^3 ^-2 minecraft:air replace
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^-2 ^1 ^2 ^-2 ^3 ^ minecraft:air replace

execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^2 ^ ^ ^2 ^ ^-2 minecraft:white_concrete replace
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^ ^ ^2 ^ ^ ^-2 minecraft:white_concrete replace
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^-2 ^ ^2 ^-2 ^ ^ minecraft:white_concrete replace

execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^1 ^ ^ ^1 ^3 ^-2 minecraft:quartz_block replace
execute if entity @s[tag=EtiLaUIr.1Waende] run fill ^-1 ^ ^2 ^-1 ^3 ^ minecraft:quartz_block replace

# Der Markierer wird sechs Meter von seiner Blickrichtung nach hinten teleportiert.
teleport @s ^ ^ ^-6 ~ ~
