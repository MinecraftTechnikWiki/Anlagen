# Je nach Zonen-Typ wird der Rüstungsständer entsprechend gedreht.
teleport @s[tag=EtiZonMa.3Kugel] ~ ~ ~ ~5 0
teleport @s[tag=EtiZonMa.3Kubus] ~ ~ ~ ~30 0

# Wenn sich in der Nähe der Zone eine andere Zone befindet, sollen keine Partikel erscheinen. Wenn die angrenzende Zone jedoch jünger als die eigene ist und eine andere Nummer besitzt sollen Partikel erscheinen.
execute at @s positioned ^ ^ ^6 if entity @e[distance=..5.5,type=minecraft:armor_stand,tag=EtiZonMa.3Zone] run tag @s add EtiZonMa.3KeinePartikel
execute at @s[tag=EtiZonMa.3Kubus,tag=!EtiZonMa.3KeinePartikel] positioned ^ ^ ^7 if entity @e[distance=..6.5,type=minecraft:armor_stand,tag=EtiZonMa.3Zone] run tag @s add EtiZonMa.3KeinePartikel
execute at @s[tag=EtiZonMa.3KeinePartikel] positioned ^ ^ ^7 unless score @s PZZonMa.3ZonenNr = @e[distance=..6.5,type=minecraft:armor_stand,tag=EtiZonMa.3Zone,sort=nearest,limit=1] PZZonMa.3ZonenNr if score @s PZZonMa.3Rang < @e[distance=..6.5,type=minecraft:armor_stand,tag=EtiZonMa.3Zone,sort=nearest,limit=1] PZZonMa.3Rang run tag @s remove EtiZonMa.3KeinePartikel

# Es erscheinen Partikel, wenn das Etikett nicht vorhanden ist.
execute at @s[tag=EtiZonMa.3Kugel,tag=!EtiZonMa.3KeinePartikel] run particle minecraft:totem_of_undying ^ ^ ^5.5 0 0 0 0.1 5 force @a[distance=..25]

execute at @s[tag=EtiZonMa.3Kubus,tag=!EtiZonMa.3KeinePartikel,y_rotation=-105..105] unless entity @s[y_rotation=-75..75] run particle minecraft:totem_of_undying ^ ^0.5 ^5.5 0 0 1 0.1 10 force @a[distance=..25]
execute at @s[tag=EtiZonMa.3Kubus,tag=!EtiZonMa.3KeinePartikel,y_rotation=-135..135] unless entity @s[y_rotation=-45..45] unless entity @s[y_rotation=75..105] unless entity @s[y_rotation=-105..-75] run particle minecraft:totem_of_undying ^ ^0.5 ^6.5 0 0 1 0.1 10 force @a[distance=..25]

execute at @s[tag=EtiZonMa.3Kubus,tag=!EtiZonMa.3KeinePartikel,y_rotation=165..15] unless entity @s[y_rotation=-165..-15] run particle minecraft:totem_of_undying ^ ^0.5 ^5.5 1 0 0 0.1 10 force @a[distance=..25]
execute at @s[tag=EtiZonMa.3Kubus,tag=!EtiZonMa.3KeinePartikel,y_rotation=135..45] unless entity @s[y_rotation=-135..-45] unless entity @s[y_rotation=165..-165] unless entity @s[y_rotation=-15..15] run particle minecraft:totem_of_undying ^ ^0.5 ^6.5 1 0 0 0.1 10 force @a[distance=..25]

# Das Etikett für keine Partikel wird wieder entfernt.
tag @s[tag=EtiZonMa.3KeinePartikel] remove EtiZonMa.3KeinePartikel
