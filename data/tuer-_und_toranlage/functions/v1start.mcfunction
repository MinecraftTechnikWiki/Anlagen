# Die Punkte-Ziele werden erstellt.
scoreboard objectives add PZTuTor.1Tor dummy ["Tür- und Toranlage.1: ",{"text":"Wert wie weit Tor offen ist","bold":true}]
scoreboard objectives add PZTuTor.1Zeit dummy ["Tür- und Toranlage.1: ",{"text":"Zeit in Ticks","bold":true}]

# Den Spielern in einem Umkreis von 15 Blöcken wird der Rüstungsständer für das Tor gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,NoGravity:true,Small:true,Tags:["EtiTuTor.1Alle","EtiTuTor.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um das Tor zu erstellen"'],minecraft:custom_name='{"text":"Schiebetor","bold":true}',minecraft:custom_data={EigTuTor.1Alle:true},minecraft:enchantment_glint_override=true] 16
