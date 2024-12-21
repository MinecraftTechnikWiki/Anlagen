# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZEinfA.1Klick minecraft.custom:minecraft.talked_to_villager ["Einfachauswahl.1: ",{"text":"Klick auf Dorfbewohner","bold":true}]

# Den Spielern in einem Umkreis von 25 Metern werden 16 Rüstungsständer gegeben, die sie platzieren können.
give @a[distance=..25] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Small:true,Tags:["EtiEinfA.1Alle","EtiEinfA.1Erstellen"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Auswahlschaltfläche"','"zu erzeugen"'],minecraft:custom_name='{"text":"Schaltfläche","bold":true}',minecraft:custom_data={EigEinfA.1Alle:true}] 16
