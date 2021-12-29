# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZLaUIr.p2Gross

# Die Rüstungsständer mit der speziellen Eigenschaft werden aus allen Spielern-Inventaren gelöscht.
clear @a minecraft:armor_stand{EigLaUIr.p2Alle:true}

# Das Etikett wird entfernt.
tag @a[tag=EtiLaUIr.p2Auswahl] remove EtiLaUIr.p2Auswahl

# An der Position des Markierers wird Luft platziert, sodass der gesamte Irrgarten entfernt wird.
execute at @e[type=minecraft:marker,tag=EtiLaUIr.p2Gang] run fill ~ ~ ~ ~-4 ~4 ~-4 minecraft:air replace

# Die gedroppten Rüstungsständer erhalten ein Etikett und alle Objekte mit diesem Etikett werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLaUIr.p2Alle:true} } }] add EtiLaUIr.p2Alle
kill @e[tag=EtiLaUIr.p2Alle]
