# Das Punktestand-Ziel wird gelöscht.
scoreboard objectives remove PZEinfA.1Klick

# Die Rüstungsständer mit der bestimmten Eigenschaft werden entfernt
clear @a[distance=..50] minecraft:armor_stand{EigEinfA.1Alle:true}

# Alle platzierten und auf dem Boden liegende Rüstungsständer werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigEinfA.1Alle:true} } }] add EtiEinfA.1Alle
kill @e[tag=EtiEinfA.1Alle]
