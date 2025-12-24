# Ein Punkte-Ziel für die Zeit der Gefangenschaft wird erstellt.
scoreboard objectives add PZKaefZ.2Zeit dummy ["Käfigzone.2: ",{text:"Zeit der Gefangenschaft"}]

# Spielern im Umkreis von 15 Blöcken werden vier Rüstungsständer gegeben. Zwei Käfigzonen und zwei Freizonen können damit platziert werden.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:{text:"Kugel",color:"red",bold:true},CustomNameVisible:true,Invisible:true,Marker:true,Small:true,Tags:["EtiKaefZ.2Alle","EtiKaefZ.2Zone","EtiKaefZ.2Kugel"],id:"minecraft:armor_stand"},minecraft:lore=["Platziere den Rüstungsständer","um die Käfigzone zu erzeugen"],minecraft:custom_name={text:"Kugel-Käfigzone",color:"red",bold:true},minecraft:custom_data={EigKaefZ.2Alle:true}]

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:{text:"Kubus",color:"red",bold:true},CustomNameVisible:true,Invisible:true,Marker:true,Rotation:[0.0f,0.0f],Small:true,Tags:["EtiKaefZ.2Alle","EtiKaefZ.2Zone","EtiKaefZ.2Kubus"],id:"minecraft:armor_stand"},minecraft:lore=["Platziere den Rüstungsständer","um die Käfigzone zu erzeugen"],minecraft:custom_name={text:"Kubus-Käfigzone",color:"red",bold:true},minecraft:custom_data={EigKaefZ.2Alle:true}]

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:{text:"Kugel",color:"green",bold:true},CustomNameVisible:true,Invisible:true,Marker:true,Small:true,Tags:["EtiKaefZ.2Alle","EtiKaefZ.2Freizone","EtiKaefZ.2Kugel"],id:"minecraft:armor_stand"},minecraft:lore=["Platziere den Rüstungsständer","um die Käfigzone zu erzeugen"],minecraft:custom_name={text:"Kugel-Zone",color:"green",bold:true},minecraft:custom_data={EigKaefZ.2Alle:true}]

give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={CustomName:{text:"Kubus",color:"green",bold:true},CustomNameVisible:true,Invisible:true,Marker:true,Rotation:[0.0f,0.0f],Small:true,Tags:["EtiKaefZ.2Alle","EtiKaefZ.2Freizone","EtiKaefZ.2Kubus"],id:"minecraft:armor_stand"},minecraft:lore=["Platziere den Rüstungsständer","um die Käfigzone zu erzeugen"],minecraft:custom_name={text:"Kubus-Zone",color:"green",bold:true},minecraft:custom_data={EigKaefZ.2Alle:true}]
