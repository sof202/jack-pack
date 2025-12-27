
craftingTable.removeByName("ae2:network/blocks/crystal_processing_charger");

#replacing charger recipes with tesla charging
<recipetype:createaddition:charging>.addJsonRecipe('dixon_charging_ae2_meteorite_compass',

{
	"type":"createaddition:charging",
	"input": {
      	"item": "minecraft:compass",
		"count": 1
	},
	"result": {
		"item": "ae2:meteorite_compass",
		"count": 1
	},
	"energy": 3200,
	"maxChargeRate": 1000
}
);




craftingTable.addShaped("dixon_ae2_guide", <item:ae2:guide>, [
    [<item:ae2:fluix_dust>, <item:ae2:logic_processor>, <item:ae2:fluix_dust>],
    [<item:minecraft:air>, <item:minecraft:book>, <item:minecraft:air>],
    [<item:minecraft:air>, <item:minecraft:air>, <item:minecraft:air>]]);


#Gating ME system behind Mekanism Teleporation Core

craftingTable.removeByName("ae2:network/blocks/controller");
craftingTable.removeByName("ae2:network/blocks/storage_drive");
craftingTable.removeByName("ae2:network/blocks/storage_chest");

craftingTable.addShaped("dixon_ae2_storage_drive", <item:ae2:drive>, [
    [<item:minecraft:iron_ingot>, <item:ae2:engineering_processor>, <item:minecraft:iron_ingot>],
    [<item:ae2:fluix_glass_cable>, <item:mekanism:teleportation_core>, <item:ae2:fluix_glass_cable>],
    [<item:minecraft:iron_ingot>, <item:ae2:engineering_processor>, <item:minecraft:iron_ingot>]]);

craftingTable.addShaped("dixon_ae2_me_chest", <item:ae2:chest>, [
    [<tag:items:forge:glass>, <item:ae2:terminal>, <tag:items:forge:glass>],
    [<item:ae2:fluix_glass_cable>, <item:mekanism:teleportation_core>, <item:ae2:fluix_glass_cable>],
    [<item:minecraft:iron_ingot>, <item:minecraft:copper_ingot>, <item:minecraft:iron_ingot>]]);

craftingTable.addShaped("dixon_ae2_me_controller", <item:ae2:controller>, [
    [<item:ae2:smooth_sky_stone_block>, <item:ae2:fluix_crystal>, <item:ae2:smooth_sky_stone_block>],
    [<item:ae2:fluix_crystal>, <item:mekanism:teleportation_core>, <item:ae2:fluix_crystal>],
    [<item:ae2:smooth_sky_stone_block>, <item:ae2:fluix_crystal>, <item:ae2:smooth_sky_stone_block>]]);

