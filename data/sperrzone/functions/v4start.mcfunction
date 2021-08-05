# Zwei Punkte-Ziele werden erstellt.
scoreboard objectives add PZSperrZ.4Ausl trigger ["Sperrzone.4: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZSperrZ.4Groes dummy ["Sperrzone.4: ",{"text":"Zonen-Größe","bold":true}]

# Eine Konstante mit dem Wert minus eins wird erstellt und alle Spieler im Umkreis von 15 Blöcken erhalten den Wert fünf für die Größe.
scoreboard players set KonstSperrZ.4MINUSEINS PZSperrZ.4Ausl -1
scoreboard players set @a[distance=..15] PZSperrZ.4Groes 5

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer, zum Platzieren der Zonen.
give @a[distance=..15] minecraft:armor_stand{EigSperrZ.4Alle:true,display:{Name:'{"text":"Kubus-Zone","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Sperrzone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Kubus-Zone","color":"gold","bold":true}',Tags:["EtiSperrZ.4Alle","EtiSperrZ.4Zone","EtiSperrZ.4Kubus"] } }
