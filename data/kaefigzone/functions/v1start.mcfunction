# Ein Punkte-Ziel für die Zeit der Gefangenschaft wird erstellt.
scoreboard objectives add PZKaefZ.1Zeit dummy ["Käfigzone.1: ",{"text":"Zeit der Gefangenschaft"}]

# Es wird Spielern im Umkreis von 15 Blöcken jeweils ein Rüstungsständer für Kugel- und Kubus-Zonen gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kugel","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,Small:true,Tags:["EtiKaefZ.1Alle","EtiKaefZ.1Zone","EtiKaefZ.1Kugel"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um die Käfigzone zu erzeugen"'],minecraft:custom_name='{"text":"Kugel-Käfigzone","color":"red","bold":true}',minecraft:custom_data={EigKaefZ.1Alle:true}]

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:'{"text":"Kubus","color":"red","bold":true}',CustomNameVisible:true,Invisible:true,Marker:true,Rotation:[0.0f,0.0f],Small:true,Tags:["EtiKaefZ.1Alle","EtiKaefZ.1Zone","EtiKaefZ.1Kubus"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um die Käfigzone zu erzeugen"'],minecraft:custom_name='{"text":"Kubus-Käfigzone","color":"red","bold":true}',minecraft:custom_data={EigKaefZ.1Alle:true}]
