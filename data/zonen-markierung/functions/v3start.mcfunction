# Zwei Punkte-Ziele werden erstellt. Das erste speichert die Nummer und das zweite die Rangfolge und ob Spieler das Spiel verlassen.
scoreboard objectives add PZZonMa.3ZonenNr dummy ["Zonen-Markierung.3: ",{"text":"Zonen-Nummer","bold":true}]
scoreboard objectives add PZZonMa.3Rang minecraft.custom:minecraft.leave_game ["Zonen-Markierung.3: ",{"text":"Rang und Spiel verlassen","bold":true}]

# Spielern im Umkreis von 15 Blöcken erhalten zwei Rüstungsständer, wobei der erste für Kugel-Zonen und der zweite für Kubus-Zonen verwendet wird.
give @a[distance=..15] minecraft:armor_stand{EigZonMa.3Alle:true,display:{Name:'{"text":"Kugel-Zone","color":"red","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um eine Kugel-Zone zu erstellen"']},EntityTag:{Small:true,Marker:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"red","bold":true}',Tags:["EtiZonMa.3Alle","EtiZonMa.3Zone","EtiZonMa.3Kugel","EtiZonMa.3Rangfolge"] } } 16
give @a[distance=..15] minecraft:armor_stand{EigZonMa.3Alle:true,display:{Name:'{"text":"Kubus-Zone","color":"red","bold":true}',Lore:['"Platziere den Rüstungsständer"','"um eine Kubus-Zone zu erstellen"']},EntityTag:{Small:true,Marker:true,Invisible:true,CustomNameVisible:true,CustomName:'{"text":"-Zone","color":"red","bold":true}',Tags:["EtiZonMa.3Alle","EtiZonMa.3Zone","EtiZonMa.3Kubus","EtiZonMa.3Rangfolge"],Rotation:[0.0f,0.0f]} } 16

# Den Spielern werden drei Blöcke ins Inventar gelegt, welche zum Markieren der Zone benutzt werden können.
give @a[distance=..15] minecraft:crafting_table{EigZonMa.3Alle:true,display:{Lore:['"Droppe den Block"','"um die Zone festzulegen"'] } } 16
give @a[distance=..15] minecraft:chest{EigZonMa.3Alle:true,display:{Lore:['"Droppe den Block"','"um die Zone festzulegen"'] } } 16
give @a[distance=..15] minecraft:furnace{EigZonMa.3Alle:true,display:{Lore:['"Droppe den Block"','"um die Zone festzulegen"'] } } 16

# Es wird eine Partikelwolke erzeugt, an deren Position ein Schild aufgestellt wird. Das wird benötigt um den Zonen-Namen direkt übergeben zu können.
summon minecraft:area_effect_cloud ~ ~1 ~ {Duration:-1,Age:-2147483648,WaitTime:-2147483648,Particle:"minecraft:block minecraft:air",Tags:["EtiZonMa.3Alle","EtiZonMa.3Schild"],CustomName:'{"text":"Unbekannt","color":"red","bold":true}'}
execute at @e[tag=EtiZonMa.3Schild] run setblock ~ ~ ~ minecraft:oak_sign[rotation=12] replace
