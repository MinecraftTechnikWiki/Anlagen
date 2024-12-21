# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZSperrZ.3Ausl trigger ["Sperrzone.3: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZSperrZ.3Groes dummy ["Sperrzone.3: ",{"text":"Zonen-Größe","bold":true}]

# Allen Spielern wird im Umkreis von 15 Blöcken der Wert für die Größe auf fünf gesetzt.
scoreboard players set @a[distance=..15] PZSperrZ.3Groes 5

# Spielern im Umkreis von 15 Blöcken wird ein Rüstungsständer ins Inventar gelegt, mit dem man Kugel-Zonen platzieren kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kugel-Zone","color":"gold","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,NoGravity:true,Small:true,Tags:["EtiSperrZ.3Alle","EtiSperrZ.3Zone","EtiSperrZ.3Kugel"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um die Sperrzone zu erzeugen"'],minecraft:custom_name='{"text":"Kugel-Zone","color":"gold","bold":true}',minecraft:custom_data={EigSperrZ.3Alle:true}]
