# Die Punkte-Ziele werden erstellt.
scoreboard objectives add PZTuTor.2Tor dummy ["Tür- und Toranlage.2: ",{"text":"Wert wie weit Tor offen ist","bold":true}]
scoreboard objectives add PZTuTor.2Zeit dummy ["Tür- und Toranlage.2: ",{"text":"Zeit in Ticks","bold":true}]

# Den Spielern in einem Umkreis von 15 Blöcken wird der Rüstungsständer für das Tor gegeben.
give @a[distance=..15] minecraft:armor_stand{EigTuTor.2Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Burgtor","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Tor zu erstellen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.2Alle","EtiTuTor.2Erstellen"]} } 16
