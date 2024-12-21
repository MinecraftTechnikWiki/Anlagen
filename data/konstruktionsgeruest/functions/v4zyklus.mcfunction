# Wenn Spieler den Rüstungsständer ausgewählt haben, erhalten sie ein Etikett.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigKonG.4Geruest:true}] run tag @s add EtiKonG.4Ausgewaehlt

# Wenn Spieler den Rüstungsständer gerade erst ausgewählt haben, wird ihnen der Auslöser-Wert und die Größe gesetzt.
scoreboard players set @a[tag=EtiKonG.4Ausgewaehlt,tag=!EtiKonG.4Auswahl] PZKonG.4Ausl -99
execute as @a[tag=EtiKonG.4Ausgewaehlt,tag=!EtiKonG.4Auswahl] unless score @s PZKonG.4Wert = @s PZKonG.4Wert run scoreboard players set @a[tag=EtiKonG.4Ausgewaehlt,tag=!EtiKonG.4Auswahl] PZKonG.4Wert 16

# Wenn Spieler den Rüstungsständer ausgewählt haben und irgend einen Auslöser angeklickt haben, wird die Auslöser-Funktion gestartet.
execute as @a[tag=EtiKonG.4Ausgewaehlt] unless entity @s[scores={PZKonG.4Ausl=0}] run function konstruktionsgeruest:v4ausloeser

# Es wird ein Etikett gegeben oder genommen, je nach dem ob man gerade Rüstungsständer ausgewählt hat, oder nicht.
tag @a[tag=EtiKonG.4Ausgewaehlt,tag=!EtiKonG.4Auswahl] add EtiKonG.4Auswahl
tag @a[tag=!EtiKonG.4Ausgewaehlt,tag=EtiKonG.4Auswahl] remove EtiKonG.4Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiKonG.4Ausgewaehlt] remove EtiKonG.4Ausgewaehlt

# Wenn der Entfernen-Rüstungsständer platziert wurde, wird das Gerüst mit einem Etikett markiert und die Plattform, sowie die Rüstungsständer verschwinden.
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Entfernen] run tag @e[dx=-47,dy=-1,dz=-47,type=minecraft:armor_stand,tag=EtiKonG.4Geruest,sort=nearest,limit=1] add EtiKonG.4Entfernen
execute at @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest,tag=EtiKonG.4Entfernen] run fill ~ ~ ~ ~47 ~ ~47 minecraft:air replace
kill @e[type=minecraft:armor_stand,tag=EtiKonG.4Entfernen]

# Wenn ein neues Gerüst gesetzt wurde, wird der Tick-Wert auf den Maximalwert gesetzt, damit die Gerüst-Funktion sofort aufgerufen wird.
execute if entity @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest,tag=!EtiKonG.4Wert,sort=nearest,limit=1] run scoreboard players operation #VarKonG.4Tick PZKonG.4Wert = VarKonG.4Ticks PZKonG.4Wert

# Jeden Tick wird die Tick-Variable um eins erhöht und wenn sie den Wert 20 erreicht, wird von allen Gerüst-Rüstungsständern die gleichnamige Funktion aufgerufen.
scoreboard players add #VarKonG.4Tick PZKonG.4Wert 1
execute if score #VarKonG.4Tick PZKonG.4Wert >= VarKonG.4Ticks PZKonG.4Wert as @e[type=minecraft:armor_stand,tag=EtiKonG.4Geruest] at @s run function konstruktionsgeruest:v4geruest
