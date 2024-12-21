# Zwei Punkte-Ziele werden erstellt. Das erste speichert die Nummer und das zweite die Rangfolge und ob Spieler das Spiel verlassen.
scoreboard objectives add PZZonMa.3ZonenNr dummy ["Zonen-Markierung.3: ",{"text":"Zonen-Nummer","bold":true}]
scoreboard objectives add PZZonMa.3Rang minecraft.custom:minecraft.leave_game ["Zonen-Markierung.3: ",{"text":"Rang und Spiel verlassen","bold":true}]

# Spielern im Umkreis von 15 Blöcken erhalten zwei Rüstungsständer, wobei der erste für Kugel-Zonen und der zweite für Kubus-Zonen verwendet wird.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"-Zone","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,Small:true,Tags:["EtiZonMa.3Alle","EtiZonMa.3Zone","EtiZonMa.3Kugel","EtiZonMa.3Rangfolge"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Kugel-Zone zu erstellen"'],minecraft:custom_name='{"text":"Kugel-Zone","color":"red","bold":true}',minecraft:custom_data={EigZonMa.3Alle:true}] 16

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"-Zone","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,Rotation:[0.0f,0.0f],Small:true,Tags:["EtiZonMa.3Alle","EtiZonMa.3Zone","EtiZonMa.3Kubus","EtiZonMa.3Rangfolge"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Kubus-Zone zu erstellen"'],minecraft:custom_name='{"text":"Kubus-Zone","color":"red","bold":true}',minecraft:custom_data={EigZonMa.3Alle:true}] 16

# Den Spielern werden drei Blöcke ins Inventar gelegt, welche zum Markieren der Zone benutzt werden können.
give @a[distance=..15] minecraft:crafting_table[minecraft:lore=['"Droppe den Block"','"um die Zone festzulegen"'],minecraft:custom_data={EigZonMa.3Alle:true}] 16
give @a[distance=..15] minecraft:chest[minecraft:lore=['"Droppe den Block"','"um die Zone festzulegen"'],minecraft:custom_data={EigZonMa.3Alle:true}] 16
give @a[distance=..15] minecraft:furnace[minecraft:lore=['"Droppe den Block"','"um die Zone festzulegen"'],minecraft:custom_data={EigZonMa.3Alle:true}] 16

# Es wird ein Markierer erzeugt, an dessen Position ein Schild aufgestellt wird. Das wird benötigt um den Zonen-Namen direkt übergeben zu können.
summon minecraft:marker ~ ~1 ~ {Tags:["EtiZonMa.3Alle","EtiZonMa.3Schild"]}
execute at @e[type=minecraft:marker,tag=EtiZonMa.3Schild] run setblock ~ ~ ~ minecraft:oak_sign[rotation=12] replace
