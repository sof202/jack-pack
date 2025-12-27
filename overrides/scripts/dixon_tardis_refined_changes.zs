#<item:irons_spellbooks:scroll>.withTag({ISB_Spells: {spellWheel: 0, mustEquip: 0, data: [{level: 3, id: "irons_spellbooks:portal", index: 0, locked: 1}], maxSpells: 1}});


// MixingManager.addRecipe(name as string, 
#heat as HeatCondition, 
#outputs as Percentaged<IItemStack>[], 
#itemInputs as IIngredientWithAmount[], 
#fluidInputs as FluidIngredient[] = [] as crafttweaker.api.fluid.FluidIngredient[], duration as int = 100);
<recipetype:create:mixing>.addRecipe("mixed", 

<constant:create:heat_condition:heated>,

[<item:tardis_refined:ars_egg>, <item:minecraft:paper>],


[
<tag:items:forge:eggs>,
<item:ae2:singularity>, 
<item:mekanism:teleportation_core>,
<item:tardis_refined:zeiton_nugget>, 
<item:alexsmobs:void_worm_eye>, 
<item:irons_spellbooks:scroll>.withTag({ISB_Spells: {spellWheel: 0, mustEquip: 0, data: [{level: 3, id: "irons_spellbooks:portal", index: 0, locked: 1}], maxSpells: 1}})
],
 
[<fluid:create_wizardry:mana> * 1000], 200);



<recipetype:createaddition:charging>.addJsonRecipe('dixon_charging_root_plant',

{
	"type":"createaddition:charging",
	"input": {
      	"item": "tardis_refined:ars_egg",
		"count": 1
	},
	"result": {
		"item": "tardis_refined:root_plant",
		"count": 1
	},
	"energy": 250000000,
	"maxChargeRate": 100000
}
);


