# Die Variable wird um eins erhöht.
scoreboard players add VarBestLi.1Nummer PZBestLi.1Wert 1

# Der Rüstungsständer erhält kurzzeitig ein Etikett, da das Schild keinen @s-Selektor unterstützt. Danach werden die Daten in dem Schild angepasst, sodass dort der Name sowie die Nummer in einem JSON-Text gespeichert werden. Anschließend wird der JSON-Text in den Namen des Rüstungsständers gespeichert.
tag @s add EtiBestLi.1Selbst
execute at @e[type=minecraft:marker,tag=EtiBestLi.1Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {Text1:'["",{"entity":"@e[tag=EtiBestLi.1Selbst,sort=nearest,limit=1]","nbt":"CustomName","interpret":true},{"score":{"name":"VarBestLi.1Nummer","objective":"PZBestLi.1Wert"},"color":"gold","bold":true}]'}
execute at @e[type=minecraft:marker,tag=EtiBestLi.1Schild,sort=nearest,limit=1] run data modify entity @s CustomName set from block ~ ~ ~ Text1
tag @s remove EtiBestLi.1Selbst

# Damit der Rüstungsständer einen zufälligen Zahlenwert besitzt, wird die erste von vier Zahlen aus der UUID geholt und modulo 100 gerechnet, sodass er einen Wert zwischen null und 99 besitzt.
execute store result score @s PZBestLi.1Wert run data get entity @s UUID[0] 1
scoreboard players operation @s PZBestLi.1Wert %= KonstBestLi.1HUNDERT PZBestLi.1Wert

# Das Etikett wird entfernt, sodass diese Funktion kein zweites mal aufgerufen wird.
tag @s remove EtiBestLi.1Name
