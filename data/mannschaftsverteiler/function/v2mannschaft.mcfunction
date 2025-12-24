# Die Beginnen-Variable wird auf 15 gesetzt.
scoreboard players set VarManSV.2Beginnen PZManSV.2Wert 15

# Die Anzahl der Spieler wird in zwei Variablen gespeichert und anschließend verechnet.
execute store result score VarManSV.2Uebrig PZManSV.2Wert run scoreboard players operation VarManSV.2Aufteilung PZManSV.2Wert = VarManSV.2Wartende PZManSV.2Wert
scoreboard players operation VarManSV.2Aufteilung PZManSV.2Wert /= VarManSV.2Mannschaften PZManSV.2Ausl
scoreboard players operation VarManSV.2Uebrig PZManSV.2Wert %= VarManSV.2Mannschaften PZManSV.2Ausl

# Alle Spieler auf der Plattform bekommen eine Nummer für eine zufällige Reihenfolge.
scoreboard players set VarManSV.2Reihenfolge PZManSV.2Wert 0
scoreboard players set @a[tag=EtiManSV.2AufPlattform] PZManSV.2Ausl 0
execute as @a[tag=EtiManSV.2AufPlattform,sort=random] store result score @s PZManSV.2Wert run scoreboard players add VarManSV.2Reihenfolge PZManSV.2Wert 1

# Wenn es mehr Spieler als Mannschaften gibt, müssen alle Spieler auf die Mannschaften verteilt werden, dazu werden zwei Variablen vorher festgelegt, damit sie dann in der Verteilungs-Funktion angewendet werden können.
scoreboard players set VarManSV.2Verteilung PZManSV.2Wert 0
scoreboard players operation VarManSV.2Schleife PZManSV.2Wert = VarManSV.2Mannschaften PZManSV.2Ausl
execute if score VarManSV.2Wartende PZManSV.2Wert >= VarManSV.2Mannschaften PZManSV.2Ausl run function mannschaftsverteiler:v2verteilung

# Falls die Anzahl der Spieler nicht auf geht, werden die übrig gebliebenen Spieler auf die Mannschaften zufällig verteilt.
scoreboard players operation VarManSV.2Schleife PZManSV.2Wert = VarManSV.2Mannschaften PZManSV.2Ausl
execute if score VarManSV.2Uebrig PZManSV.2Wert matches 1.. run function mannschaftsverteiler:v2uebrig

# Wenn Spieler übrig geblieben sind, wird den Partikelwolken die nach einer zufälligen Reihenfolge ausgewählt wurden, eine Nummer vergeben.
scoreboard players set VarManSV.2Reihenfolge PZManSV.2Wert 0
execute as @e[type=minecraft:area_effect_cloud,tag=EtiManSV.2Reihenfolge,sort=random] store result score @s PZManSV.2Ausl run scoreboard players add VarManSV.2Reihenfolge PZManSV.2Wert 1

# Die Partikelwolken vergeben den übrig gebliebenen Spielern ihre Nummer, sodass diese in zufälligen Mannschaften verteilt werden können.
execute as @e[type=minecraft:area_effect_cloud,tag=EtiManSV.2Reihenfolge] at @a[scores={PZManSV.2Ausl=0}] if score @s PZManSV.2Wert = @p PZManSV.2Wert run scoreboard players operation @p PZManSV.2Ausl = @s PZManSV.2Ausl

# Der Auslöse-Wert bestimmt die Mannschaft, in die die Spieler hinein gesetzt werden.
team join TMManSV.2Team1 @a[scores={PZManSV.2Ausl=1}]
team join TMManSV.2Team2 @a[scores={PZManSV.2Ausl=2}]
team join TMManSV.2Team3 @a[scores={PZManSV.2Ausl=3}]
team join TMManSV.2Team4 @a[scores={PZManSV.2Ausl=4}]

# Die Spieler erhalten abhängig von ihrer Mannschaft eine Titel-Nachricht in dessen Farbe.
title @a[team=TMManSV.2Team1] title ["",{text:"Mannschaft 1!",color:"red",bold:true}]
title @a[team=TMManSV.2Team2] title ["",{text:"Mannschaft 2!",color:"blue",bold:true}]
title @a[team=TMManSV.2Team3] title ["",{text:"Mannschaft 3!",color:"green",bold:true}]
title @a[team=TMManSV.2Team4] title ["",{text:"Mannschaft 4!",color:"yellow",bold:true}]

# Alle Spieler erhalten abhängig von der Mannschaft einen Helm in der entsprechenden Farbe.
item replace entity @a[team=TMManSV.2Team1] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.2Alle:true},minecraft:dyed_color=16711680]
item replace entity @a[team=TMManSV.2Team2] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.2Alle:true},minecraft:dyed_color=255]
item replace entity @a[team=TMManSV.2Team3] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.2Alle:true},minecraft:dyed_color=6192150]
item replace entity @a[team=TMManSV.2Team4] armor.head with minecraft:leather_helmet[minecraft:enchantments={"minecraft:binding_curse":1},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:dyed_color"]},minecraft:custom_data={EigManSV.2Alle:true},minecraft:dyed_color=16701501]

# Der Wert wird wieder auf null gesetzt und alle Spieler werden auf der Plattform verteilt.
scoreboard players set @a[tag=EtiManSV.2AufPlattform] PZManSV.2Ausl 0
spreadplayers ~ ~ 2 4 true @a[tag=EtiManSV.2AufPlattform]
