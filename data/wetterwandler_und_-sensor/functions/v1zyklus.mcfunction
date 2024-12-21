
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigWetWS.1Sensor:true}] run tag @s add EtiWetWS.1Ausgewaehlt

tag @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,predicate=wetterwandler_und_-sensor:v1niederschlag] add EtiWetWS.1Niederschlag

tag @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,predicate=wetterwandler_und_-sensor:v1gewitter] add EtiWetWS.1Gewitter

tellraw @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,tag=EtiWetWS.1Niederschlag] ["Wetterwandler und -sensor.1:\n",{"text":"niederschlag == ","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,tag=!EtiWetWS.1Niederschlag] ["Wetterwandler und -sensor.1:\n",{"text":"niederschlag == ","bold":true},{"text":"falsch","color":"red","bold":true}]

tellraw @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,tag=EtiWetWS.1Gewitter] ["",{"text":"gewitter == ","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl,tag=!EtiWetWS.1Gewitter] ["",{"text":"gewitter == ","bold":true},{"text":"falsch","color":"red","bold":true}]

tag @a[tag=EtiWetWS.1Niederschlag] remove EtiWetWS.1Niederschlag
tag @a[tag=EtiWetWS.1Gewitter] remove EtiWetWS.1Gewitter

tag @a[tag=EtiWetWS.1Ausgewaehlt,tag=!EtiWetWS.1Auswahl] add EtiWetWS.1Auswahl
tag @a[tag=!EtiWetWS.1Ausgewaehlt,tag=EtiWetWS.1Auswahl] remove EtiWetWS.1Auswahl

tag @a[tag=EtiWetWS.1Ausgewaehlt] remove EtiWetWS.1Ausgewaehlt
