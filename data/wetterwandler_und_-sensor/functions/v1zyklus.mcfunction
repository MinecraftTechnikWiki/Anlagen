
tag @a[nbt={SelectedItem:{tag:{EigWetWS.1Sensor:true} } }] add EtiWetWS.1Sensor

tag @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,predicate=wetterwandler_und_-sensor:v1niederschlag] add EtiWetWS.1Niederschlag

tag @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,predicate=wetterwandler_und_-sensor:v1gewitter] add EtiWetWS.1Gewitter

tellraw @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,tag=EtiWetWS.1Niederschlag] ["Wetterwandler und -sensor.1:\n",{"text":"niederschlag == ","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,tag=!EtiWetWS.1Niederschlag] ["Wetterwandler und -sensor.1:\n",{"text":"niederschlag == ","bold":true},{"text":"falsch","color":"red","bold":true}]

tellraw @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,tag=EtiWetWS.1Gewitter] ["",{"text":"gewitter == ","bold":true},{"text":"wahr","color":"green","bold":true}]
tellraw @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht,tag=!EtiWetWS.1Gewitter] ["",{"text":"gewitter == ","bold":true},{"text":"falsch","color":"red","bold":true}]

tag @a[tag=EtiWetWS.1Niederschlag] remove EtiWetWS.1Niederschlag
tag @a[tag=EtiWetWS.1Gewitter] remove EtiWetWS.1Gewitter

tag @a[tag=EtiWetWS.1Sensor,tag=!EtiWetWS.1Nachricht] add EtiWetWS.1Nachricht
tag @a[tag=!EtiWetWS.1Sensor,tag=EtiWetWS.1Nachricht] remove EtiWetWS.1Nachricht

tag @a[tag=EtiWetWS.1Sensor] remove EtiWetWS.1Sensor
