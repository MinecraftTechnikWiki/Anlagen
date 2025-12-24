# Dem Drop wird zur besseren Markierung ein Etikett gegeben.
tag @n[distance=..3,type=minecraft:item] add EtiZonMa.3Drop

# Die Drop-Daten werden in den vierten Slot des Rüstungsständers kopiert. Danach erhält er ein Etikett.
data modify entity @s equipment.head set from entity @n[tag=EtiZonMa.3Drop] Item
execute store result score @s PZZonMa.3ZonenNr run data get entity @n[tag=EtiZonMa.3Drop] Item.id
tag @s add EtiZonMa.3Symbol

# Für das bessere Erkennen wird dem Rüstungsständer ein Etikett gegeben.
tag @s add EtiZonMa.3Name

# Der Name des Drops und des Rüstungsständers werden innerhalb des Textes des Textdarstellers zusammengefügt und gespeichert.
summon minecraft:text_display ~ ~ ~ {text:[{selector:"@n[tag=EtiZonMa.3Drop]",color:"gold",bold:true},{entity:"@n[tag=EtiZonMa.3Name]",nbt:"CustomName",interpret:true}],Tags:["EtiZonMa.3Alle","EtiZonMa.3Text"]}

# Der zusammengesetzte Namen im Textdarsteller, wird in den Namen des Rüstungsständers gespeichert.
data modify entity @s CustomName set from entity @n[type=minecraft:text_display,tag=EtiZonMa.3Text] text

# Der Textdarsteller und der Drop werden gelöscht.
kill @n[type=minecraft:text_display,tag=EtiZonMa.3Text]
kill @n[type=minecraft:item,tag=EtiZonMa.3Drop]

# Das Etikett wird wieder entfernt.
tag @s remove EtiZonMa.3Name
