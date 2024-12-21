# Das Punkte-Ziel, für das Erkennen von Rechtsklicks auf Dorfbewohnern, wird erstellt.
scoreboard objectives add PZMehrfA.1Klick minecraft.custom:minecraft.talked_to_villager ["Mehrfachauswahl.1: ",{"text":"Klick auf Dorfbewohner","bold":true}]

# Den Spielern in einem Umkreis von 25 Metern werden 16 Rüstungsständer ins Inventar gelegt.
give @a[distance=..25] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Small:true,Tags:["EtiMehrfA.1Alle","EtiMehrfA.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Schaltfläche"','"zu erstellen"'],minecraft:custom_name='{"text":"Schaltfläche","bold":true}',minecraft:custom_data={EigMehrfA.1Alle:true}] 16
