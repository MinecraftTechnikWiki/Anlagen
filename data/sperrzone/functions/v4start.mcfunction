# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZSperrZ.4Ausl trigger ["Sperrzone.4: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZSperrZ.4Groes dummy ["Sperrzone.4: ",{"text":"Zonen-Größe","bold":true}]

# Eine Konstante mit dem Wert minus eins wird erstellt und alle Spieler im Umkreis von 15 Blöcken erhalten den Wert fünf für die Größe.
scoreboard players set KonstSperrZ.4MINUSEINS PZSperrZ.4Ausl -1
scoreboard players set @a[distance=..15] PZSperrZ.4Groes 5

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer, zum Platzieren der Zonen.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kubus-Zone","color":"gold","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,NoGravity:true,Small:true,Tags:["EtiSperrZ.4Alle","EtiSperrZ.4Zone","EtiSperrZ.4Kubus"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um die Sperrzone zu erzeugen"'],minecraft:custom_name='{"text":"Kubus-Zone","color":"gold","bold":true}',minecraft:custom_data={EigSperrZ.4Alle:true}]
