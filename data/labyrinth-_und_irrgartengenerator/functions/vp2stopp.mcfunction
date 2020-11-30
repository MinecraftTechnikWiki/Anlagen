# Das Punktestand-Ziel wird entfernt.
scoreboard objectives remove PZLaUIr.p2Gross

# Die Rüstungsständer mit der speziellen Eigenschaft werden aus allen Spielern-Inventaren gelöscht.
clear @a minecraft:armor_stand{EigLaUIr.p2Alle:true}

# An der Position der Partikelwolken wird Luft platziert, sodass kein Irrgarten mehr übrig bleibt.
execute at @e[type=minecraft:area_effect_cloud,tag=EtiLaUIr.p2Gang] run fill ~ ~ ~ ~-3 ~3 ~-3 minecraft:air replace

# Die gedroppten Rüstungsständer erhalten ein Etikett und alle Objekte mit diesem Etikett werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLaUIr.p2Alle:true} } }] add EtiLaUIr.p2Alle
kill @e[tag=EtiLaUIr.p2Alle]
