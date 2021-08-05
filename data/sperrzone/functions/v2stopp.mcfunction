# Die Rüstungsständer werden wieder aus dem Inventar gelöscht.
clear @a minecraft:armor_stand{EigSperrZ.2Alle:true}

# Die platzierten und auf den Boden geworfenen Rüstungsständer werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigSperrZ.2Alle:true} } }] add EtiSperrZ.2Alle
kill @e[tag=EtiSperrZ.2Alle]
