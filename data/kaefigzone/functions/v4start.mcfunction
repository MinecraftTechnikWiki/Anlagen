# Drei Punkte-Ziele werden erstellt.
scoreboard objectives add PZKaefZ.4Ausl trigger ["Sperrzone.4: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZKaefZ.4Groes dummy ["Sperrzone.4: ",{"text":"Zonen-Größe","bold":true}]
scoreboard objectives add PZKaefZ.4Zeit dummy ["Käfigzone.4: ",{"text":"Zeit der Gefangenschaft","bold":true}]

# Eine Konstante mit dem Wert minus eins wird erstellt und alle Spieler im Umkreis von 15 Blöcken erhalten den Wert fünf für die Größe.
scoreboard players set KonstKaefZ.4MINUSEINS PZKaefZ.4Ausl -1
scoreboard players set @a[distance=..15] PZKaefZ.4Groes 5
scoreboard players set VarKaefZ.4Gefangen PZKaefZ.4Zeit 200

# Spieler im Umkreis von 15 Blöcken erhalten einen Rüstungsständer, zum Platzieren der Zonen.
give @a[distance=..15] minecraft:armor_stand{EigKaefZ.4Alle:true,display:{Name:'{"text":"Kubus-Zone","color":"gold","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um die Sperrzone zu erzeugen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"Kubus-Zone","color":"gold","bold":true}',Tags:["EtiKaefZ.4Alle","EtiKaefZ.4Zone","EtiKaefZ.4Kubus","EtiKaefZ.4Erstellen"] } }
