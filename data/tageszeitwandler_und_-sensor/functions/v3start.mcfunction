# Das Punkte-Ziel wird erstellt
scoreboard objectives add PZTagZWS.3Wert trigger ["Tageszeitwandler und -sensor.3: ",{"text":"Wert der Variablen","bold":true}]

# Die Variablen werden gesetzt und dabei wird die Zeit-Variable direkt durch die aktuelle Tageszeit definiert
execute store result score VarTagZWS.3Zeit PZTagZWS.3Wert run time query daytime
scoreboard players set VarTagZWS.3Schnelligkeit PZTagZWS.3Wert 1

# Spielern im Umkreis von 15 Metern wird ein Rüstungsständer und mehrere Uhren ins Inventar gegeben
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:daylight_detector"}],CustomName:'{"text":"Tag-Nacht-Rhythmusanlage","color":"gold","bold":true}',CustomNameVisible:true,DisabledSlots:2039583,Invisible:true,NoGravity:true,Small:true,Tags:["EtiTagZWS.3Alle","EtiTagZWS.3TagNachtAnlage"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den"','"Rüstungsständer um"','"die Tag-Nacht-Rhytrmusanlage"','"zu erstellen"'],minecraft:custom_name='{"text":"Tag-Nacht-Rhythmusanlage","color":"gold","bold":true}',minecraft:custom_data={EigTagZWS.3Alle:true}]

give @a[distance=..15] minecraft:clock[minecraft:lore=['"Wirf mit Q die"','"Uhr auf die"','"Tag-Nacht-Ryhtmusanlage"'],minecraft:custom_data={EigTagZWS.3Alle:true}] 4

# Die Spielregel für den Tag-Nacht-Rhythmus wird auf Stillstand gesetzt
gamerule doDaylightCycle false
