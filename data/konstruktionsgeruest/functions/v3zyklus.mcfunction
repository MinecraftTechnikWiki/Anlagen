# Wenn Spieler den Rüstungsständer ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKonG.3Geruest:true}] run tag @s add EtiKonG.3Ausgewaehlt

# Wenn Spieler den Rüstungsständer gerade erst ausgewählt haben, wird ihnen der Auslöser-Wert und die Größe gesetzt.
scoreboard players set @a[tag=EtiKonG.3Ausgewaehlt,tag=!EtiKonG.3Auswahl] PZKonG.3Ausl -99
execute as @a[tag=EtiKonG.3Ausgewaehlt,tag=!EtiKonG.3Auswahl] unless score @s PZKonG.3Wert = @s PZKonG.3Wert run scoreboard players set @a[tag=EtiKonG.3Ausgewaehlt,tag=!EtiKonG.3Auswahl] PZKonG.3Wert 16

# Wenn Spieler den Rüstungsständer ausgewählt haben und irgend einen Auslöser angeklickt haben, wird die Auslöser-Funktion gestartet.
execute as @a[tag=EtiKonG.3Ausgewaehlt] unless entity @s[scores={PZKonG.3Ausl=0}] run function konstruktionsgeruest:v3ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade Rüstungsständer ausgewählt hat, oder nicht.
tag @a[tag=EtiKonG.3Ausgewaehlt,tag=!EtiKonG.3Auswahl] add EtiKonG.3Auswahl
tag @a[tag=!EtiKonG.3Ausgewaehlt,tag=EtiKonG.3Auswahl] remove EtiKonG.3Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKonG.3Ausgewaehlt] remove EtiKonG.3Ausgewaehlt

# Wenn der Entfernen-Rüstungsständer platziert wurde, wird das Gerüst mit einem Etikett markiert und die Plattform, sowie die Rüstungsständer verschwinden.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Entfernen] run tag @e[dx=-47,dy=-1,dz=-47,type=minecraft:armor_stand,tag=EtiKonG.3Geruest,sort=nearest,limit=1] add EtiKonG.3Entfernen
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest,tag=EtiKonG.3Entfernen] run fill ~ ~ ~ ~47 ~ ~47 minecraft:air replace
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest,tag=EtiKonG.3Entfernen] run kill @e[type=!minecraft:player,dx=15,dy=15,dz=15]
kill @e[type=minecraft:armor_stand,tag=EtiKonG.3Entfernen]

# Wenn ein neues Gerüst gesetzt wurde, wird der Tick-Wert auf den Maximalwert gesetzt, damit die Gerüst-Funktion sofort aufgerufen wird.
execute if entity @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest,tag=!EtiKonG.3Wert,sort=nearest,limit=1] run scoreboard players operation #VarKonG.3Tick PZKonG.3Wert = VarKonG.3Ticks PZKonG.3Wert

# Jeden Tick wird die Tick-Variable um eins erhöht und wenn sie den Wert 20 erreicht, wird von allen Gerüst-Rüstungsständern die gleichnamige Funktion aufgerufen.
scoreboard players add #VarKonG.3Tick PZKonG.3Wert 1
execute if score #VarKonG.3Tick PZKonG.3Wert >= VarKonG.3Ticks PZKonG.3Wert as @e[type=minecraft:armor_stand,tag=EtiKonG.3Geruest] at @s run function konstruktionsgeruest:v3geruest
