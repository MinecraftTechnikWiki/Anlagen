# Wenn der Entfernen-Rüstungsständer platziert wurde, wird das Gerüst mit einem Etikett markiert und die Plattform, sowie die Rüstungsständer verschwinden.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Entfernen] run tag @e[dx=-15,dy=-1,dz=-15,type=minecraft:armor_stand,tag=EtiKonG.2Geruest] add EtiKonG.2Entfernen
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest,tag=EtiKonG.2Entfernen] run fill ~ ~ ~ ~15 ~ ~15 minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest,tag=EtiKonG.2Entfernen] run kill @e[type=!minecraft:player,dx=15,dy=15,dz=15]
kill @e[type=minecraft:armor_stand,tag=EtiKonG.2Entfernen]

# Jeden Tick wird die Tick-Variable um eins erhöht und wenn sie den Wert 20 erreicht, wird von allen Gerüst-Rüstungsständern die gleichnamige Funktion aufgerufen.
scoreboard players add #VarKonG.2Tick PZKonG.2Wert 1
execute if score #VarKonG.2Tick PZKonG.2Wert matches 20.. as @e[type=minecraft:armor_stand,tag=EtiKonG.2Geruest] at @s run function konstruktionsgeruest:v2geruest
