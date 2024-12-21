# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZWetWS.3Wert trigger ["Wetterwandler und -sensor.3: ",{"text":"Wert der Variablen","bold":true}]

# Die Konstante Hundert wird erstellt.
scoreboard players set KonstWetWS.3ZWANZIG PZWetWS.3Wert 20

# Die Variable für Dauer des Wetters sowie der Rüstungsständer der die Wetterart speichert werden erstellt.
scoreboard players set VarWetWS.3Dauer PZWetWS.3Wert 1
summon minecraft:armor_stand ~ ~1 ~ {Small:true,Marker:true,NoGravity:true,CustomNameVisible:true,CustomName:'{"text":"klares Wetter","color":"yellow","bold":true}',Tags:["EtiWetWS.3Alle","EtiWetWS.3Wetter"]}
#data merge storage wetterwandler_und_-sensor:v1wetter_art {EigWetWS_3Wetter:'{"text":"klares Wetter","color":"yellow","bold":true}'}

# Spielern im Umkreis von 15 Metern wird ein Rüstungsständer und mehrere Wasserflaschen ins Inventar gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={ArmorItems:[{},{},{},{count:1,id:"minecraft:conduit"}],CustomName:'{"text":"Wetteranlage","color":"aqua","bold":true}',CustomNameVisible:true,DisabledSlots:2039583,Invisible:true,NoGravity:true,Small:true,Tags:["EtiWetWS.3Alle","EtiWetWS.3Wetteranlage"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den"','"Rüstungsständer um"','"die Wetteranlage"','"zu erstellen"'],minecraft:custom_name='{"text":"Wetteranlage","color":"aqua","bold":true}',minecraft:custom_data={EigWetWS.3Alle:true}]

give @a[distance=..15] minecraft:potion[minecraft:lore=['"Wirf mit Q die"','"Wasserflasche auf"','"die Wetteranlage"'],minecraft:custom_data={EigWetWS.3Alle:true},minecraft:potion_contents={potion:"minecraft:water"}] 4
