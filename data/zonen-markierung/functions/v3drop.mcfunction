# Dem Drop wird zur besseren Markierung ein Etikett gegeben.
tag @e[distance=..3,type=minecraft:item,sort=nearest,limit=1] add EtiZonMa.3Drop

# Die Drop-Daten werden in den vierten Slot des Rüstungsständers kopiert. Danach erhält er ein Etikett.
data modify entity @s ArmorItems[3] set from entity @e[tag=EtiZonMa.3Drop,sort=nearest,limit=1] Item
execute store result score @s PZZonMa.3ZonenNr run data get entity @e[tag=EtiZonMa.3Drop,sort=nearest,limit=1] Item.id
tag @s add EtiZonMa.3Symbol

# Für das bessere Erkennen wird dem Rüstungsständer ein Etikett gegeben.
tag @s add EtiZonMa.3Name

# Von der Position des Markierers bei dem ein Schild steht, werden die Daten des Drops und des Rüstungsständers zusammengefügt und als Text gespeichert.
execute at @e[type=minecraft:marker,tag=EtiZonMa.3Schild,sort=nearest,limit=1] run data merge block ~ ~ ~ {front_text:{messages:['[{"selector":"@e[tag=EtiZonMa.3Drop,sort=nearest,limit=1]","color":"gold","bold":true},{"entity":"@e[tag=EtiZonMa.3Name,sort=nearest,limit=1]","nbt":"CustomName","interpret":true}]','""','""','""']} }

# Der zusammengesetzte Namen im Schild, wird in den Namen des Rüstungsständers gespeichert.
execute at @e[type=minecraft:marker,tag=EtiZonMa.3Schild,sort=nearest,limit=1] run data modify entity @s CustomName set from block ~ ~ ~ front_text.messages[0]

# Der Drop wird gelöscht.
kill @e[tag=EtiZonMa.3Drop,sort=nearest,limit=1]

# Das Etikett wird wieder entfernt.
tag @s remove EtiZonMa.3Name
