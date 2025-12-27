<recipetype:createaddition:rolling>.addJsonRecipe('dixon_extra_straw',

{
	"type":"createaddition:rolling",
	"input": {
      	"item": "ae2:silicon"
	},
	"result": {
		"item": "createaddition:straw",
		"count": 1
	}
}

);



# new hyper experience recipe uses liquid mana
<recipetype:create:mixing>.removeByName('create_enchantment_industry:mixing/hyper_experience');


<recipetype:create:mixing>.addJsonRecipe('dixon_cei_hyper_experience',

{
  "type": "create:mixing",
  "ingredients": [
    {
      "item": "minecraft:glow_ink_sac"
    },
    {
      "item": "minecraft:lapis_lazuli"
    },
    {
      "fluid": "create_enchantment_industry:experience",
      "amount": 50
    },
	{
      "fluid": "create_wizardry:mana",
      "amount": 500
    }
  ],
  "results": [
    {
      "fluid": "create_enchantment_industry:hyper_experience",
      "amount": 10
    }
  ],
  "heatRequirement": "superheated"
}
);

#using FE to charge lightning bottles and buckets. getting liquid lightining from energy
<recipetype:createaddition:charging>.addJsonRecipe('dixon_charging_lightning_bottle',

{
	"type":"createaddition:charging",
	"input": {
      	"item": "minecraft:glass_bottle",
		"count": 1
	},
	"result": {
		"item": "irons_spellbooks:lightning_bottle",
		"count": 1
	},
	"energy": 25000,
	"maxChargeRate": 10000
}
);

<recipetype:createaddition:charging>.addJsonRecipe('dixon_charging_lightning_bucket',

{
	"type":"createaddition:charging",
	"input": {
      	"item": "minecraft:bucket",
		"count": 1
	},
	"result": {
		"item": "create_wizardry:lightning_bucket",
		"count": 1
	},
	"energy": 100000,
	"maxChargeRate": 10000
}
);

<recipetype:create:mixing>.addJsonRecipe('dixon_crude_oil_from_seed_oil',

{
  "type": "create:mixing",
  "ingredients": [
   {
      "fluid": "create_wizardry:lightning",
      "amount": 250
    },
    {
      "fluid": "createaddition:seed_oil",
      "amount": 100
    },
	{
      "fluid": "create_enchantment_industry:hyper_experience",
      "amount": 5
    }
  ],
  "results": [
    {
      "fluid": "tfmg:crude_oil",
      "amount": 50
    }
  ],
  "heatRequirement": "heated"
}
);

#removing radial engine recipe as it is bugged
craftingTable.removeByName("tfmg:crafting/kinetics/radial_engine");

<recipetype:create:crushing>.addJsonRecipe('dixon_crushing_rhyolite',

{
  "type": "create:crushing",
  "ingredients": [
    {
      "item": "twigs:rhyolite"
    }
  ],
  "processingTime": 250,
  "results": [
    {
      "chance": 0.2,
      "item": "moremekanismprocessing:dirty_dust_lapis"
    },
    {
      "chance": 0.005,
      "item": "minecraft:lapis_lazuli"
    }
  ]
}
);

<recipetype:create:mixing>.addJsonRecipe('dixon_lapis_from_dust',

{
  "type": "create:mixing",
  "ingredients": [
   {
      "item": "moremekanismprocessing:dirty_dust_lapis",
    },
    {
      "item": "moremekanismprocessing:dirty_dust_lapis",
    },
    {
      "fluid": "minecraft:water",
      "amount": 100
    }
  ],
  "results": [
    {
      "item": "minecraft:lapis_lazuli",
      "amount": 1
    }
  ],
  "heatRequirement": "none"
}
);


##Irons Spell Blood From Tinkers Meat Soup
<recipetype:create:mixing>.addJsonRecipe('dixon_blood_from_meat_soup',

{
  "type": "create:mixing",
  "ingredients": [
   
    {
      "fluid": "tconstruct:meat_soup",
      "amount": 10
    },
    {
      "fluid": "minecraft:water",
      "amount": 250
    }
  ],
  "results": [
    {
      "fluid": "create_wizardry:blood",
      "amount": 250
    }
  ],
  "heatRequirement": "none"
}
);

#Making Resistors Easier, negating the need for winding. You make a full resistor from the start
<recipetype:tfmg:winding>.removeByName('tfmg:winding/resistor');
craftingTable.removeByName("tfmg:crafting/kinetics/unfinished_resistor");
craftingTable.removeByName("tfmg:crafting/kinetics/unfinished_resistorfrom_slime");

craftingTable.addShaped("dixon_resitor", <item:tfmg:resistor>, [
    [<item:minecraft:air>, <tag:items:forge:wires/copper>, <item:minecraft:air>],
    [<item:tfmg:constantan_wire>, <item:tfmg:plastic_sheet>, <item:tfmg:constantan_wire>],
    [<item:minecraft:air>, <tag:items:forge:wires/copper>, <item:minecraft:air>]]);

craftingTable.addShaped("dixon_belt_from_rubber", (<item:create:belt_connector> * 9), [
    [<item:minecraft:air>, <item:minecraft:air>, <item:minecraft:air>],
    [<item:tfmg:rubber_sheet>,<item:tfmg:rubber_sheet>, <item:tfmg:rubber_sheet>],
    [<item:minecraft:air>, <item:minecraft:air>, <item:minecraft:air>]]);
