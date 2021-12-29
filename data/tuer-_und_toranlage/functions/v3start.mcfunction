# Die Punkte-Ziele werden erstellt.
scoreboard objectives add PZTuTor.3Tor dummy ["Tür- und Toranlage.3: ",{"text":"Wert wie weit Tor offen ist","bold":true}]
scoreboard objectives add PZTuTor.3Zeit dummy ["Tür- und Toranlage.3: ",{"text":"Zeit in Ticks","bold":true}]

# Den Spielern in einem Umkreis von 15 Blöcken wird der Rüstungsständer für das Tor gegeben.
give @a[distance=..15] minecraft:armor_stand{EigTuTor.3Alle:true,Enchantments:[{id:-1}],display:{Name:'{"text":"Aufklapptor","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um das Tor zu erstellen"']},EntityTag:{Small:true,Marker:true,Invisible:true,NoGravity:true,Tags:["EtiTuTor.3Alle","EtiTuTor.3Erstellen"]} } 16
