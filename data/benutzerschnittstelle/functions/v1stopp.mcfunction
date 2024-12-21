# Das Punkte-Ziel wird wieder entfernt.
scoreboard objectives remove PZBeScSt.1Ausl

# Das Etikett zur Auswahl des Stockes wird wieder entfernt, falls es vorhanden ist.
tag @a[tag=EtiBeScSt.1Auswahl] remove EtiBeScSt.1Auswahl

# Der Stock wird entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigBeScSt.1Alle:true}]

# Falls der Stock auf den Boden geworfen wurde, wird er entfernt. Die beiden Rüstungsständer werden ebenfalls entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBeScSt.1Alle:true}] run kill @s
kill @e[tag=EtiBeScSt.1Alle]
