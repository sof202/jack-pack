craftingTable.removeByName("ad_astra:fuel_refinery");
craftingTable.removeByName("ad_astra:nasa_workbench");
craftingTable.removeByName("ad_astra:oxygen_loader");
craftingTable.removeByName("ad_astra:steel_engine");
craftingTable.removeByName("ad_astra:rocket_fin");
craftingTable.removeByName("ad_astra:rocket_nose_cone");
craftingTable.removeByName("ad_astra:desh_engine");
craftingTable.removeByName("ad_astra:ostrum_engine");
craftingTable.removeByName("ad_astra:etrionic_blast_furnace");
<recipetype:ad_astra:nasa_workbench>.removeAll();
<recipetype:ad_astra:alloying>.removeAll();


## <item:mekanism:purification_chamber>

craftingTable.addShaped("dixon_fuel_refinery", <item:ad_astra:fuel_refinery>, [
    [<tag:items:forge:plates/steel>, <item:mekanism:hdpe_sheet>, <tag:items:forge:plates/steel>],
    [<item:create:fluid_tank>, <item:mekanism:purification_chamber>, <item:create:fluid_tank>],
    [<tag:items:forge:plates/steel>, <item:mekanism:hdpe_sheet>, <tag:items:forge:plates/steel>]]);

## <item:mekanism:electrolytic_separator>

craftingTable.addShaped("dixon_oxygen_loader", <item:ad_astra:oxygen_loader>, [
    [<tag:items:forge:plates/steel>, <item:mekanism:hdpe_sheet>, <tag:items:forge:plates/steel>],
    [<item:create:fluid_tank>, <item:mekanism:electrolytic_separator>, <item:ad_astra:gas_tank>],
    [<tag:items:forge:plates/steel>, <item:mekanism:hdpe_sheet>, <tag:items:forge:plates/steel>]]);


<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_steel_rocket_engine',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "O": {
      "item": "mekanism:block_refined_obsidian"
    },
    "A": {
      "tag": "forge:plates/steel"
    },
    "I": {
      "item": "cataclysm:ignitium_ingot"
    },
    "P": {
      "item": "tfmg:steel_pipe"
    },
    "R": {
      "item": "mekanism:pressurized_reaction_chamber"
    }
  },
  "pattern": [
    " AAA ",
    "AAOAA",
    "AOIOA",
    "ARORA",
    "PP PP",
    "AP PA",
    "A   A",
  ],
  "result": {
    "count": 2,
    "item": "ad_astra:steel_engine"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_rocket_fin',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "C": {
      "item": "tamg:carbon_fibre"
    },
    "I": {
      "item": "ad_astra:steel_rod"
    },
    "P": {
      "item": "mekanism:hdpe_sheet"
    }
  },
  "pattern": [
    "IP   ",
    "ICP  ",
    "ICCP ",
    "ICCCP",
    "ICCCP",
    "ICCCP",
    "ICCCP",
  ],
  "result": {
    "count": 1,
    "item": "ad_astra:rocket_fin"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_rocket_nose_cone',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "C": {
      "item": "tamg:carbon_fibre"
    },
    "P": {
      "item": "mekanism:hdpe_sheet"
    },
    "L": {
      "item": "minecraft:lightning_rod"
    }
  },
  "pattern": [
    "   L   ",
    "  PCP  ",
    " PCCCP ",
    "PCCCCCP",
   
  ],
  "result": {
    "count": 1,
    "item": "ad_astra:rocket_nose_cone"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_rocket_tier_1',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "C": {
      "tag": "forge:plates/steel"
    },
    "P": {
      "item": "mekanism:hdpe_sheet"
    },
    "E": {
      "item": "ad_astra:steel_engine"
    },
    "F": {
      "item": "ad_astra:rocket_fin"
    },
    "N": {
      "item": "ad_astra:rocket_nose_cone"
    },
    "I": {
      "item": "mekanism:steel_casing"
    },
    "T": {
      "item": "ad_astra:steel_tank"
    }
  },
  "pattern": [
    "   N   ",
    "  CCC  ",
    " CCPCC ",
    " CPIPC ",
    " CPIPC ",
    " CPIPC ",
    " CTCTC ",
    "FF E FF",
    "F     F",
   
  ],
  "result": {
    "count": 1,
    "item": "ad_astra:tier_1_rocket"
  }
});

#Tier 2 Rocket should be easy to make so Moon and Mars unlcoked roughly similar time
<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_rocket_tier_2',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "D": {
      "item": "ad_astra:desh_plate"
    },
    "R": {
      "item": "ad_astra:tier_1_rocket"
    },
    "S": {
      "item": "mekanismgenerators:solar_generator"
    },
    "O": {
      "item": "ad_astra:oxygen_distributor"
    },
    "E": {
      "item": "mekanism:elite_energy_cube"
    },
    "N": {
      "item": "minecraft:lightning_rod"
    }
  },
  "pattern": [
    "  N  ",
    " DDD ",
    "SDRDS",
    "SDODS",
    "SDEDS",
    
   
  ],
  "result": {
    "count": 1,
    "item": "ad_astra:tier_2_rocket"
  }
});


#Making the Moon worth going to

// CrushingManager.addRecipe(name as string, output as Percentaged<IItemStack>[], input as IIngredient, duration as int = 100);
<recipetype:create:crushing>.addRecipe("dixon_moon_sand_crushing", 
[

<item:mekanism:dirty_dust_gold> % 2, 
<item:mekanism:dirty_dust_tin> % 2,
<item:moremekanismprocessing:shard_aluminum> % 2,
<item:moremekanismprocessing:shard_amethyst> % 2,
<item:moremekanismprocessing:shard_cobalt> % 2,
<item:moremekanismprocessing:shard_desh> % 2,
<item:moremekanismprocessing:dirty_dust_zinc> % 2,
<item:mekanism:dust_diamond> % 2,
<item:tardis_refined:zeiton_nugget> % 2,

], 

<item:ad_astra:moon_sand>, 200);

#Making Mars worth going to


<recipetype:mekanism:enriching>.addJsonRecipe("dixon_redstone",
{"type":"mekanism:enriching","input":{"ingredient":{"item":"moremekanismprocessing:dirty_dust_redstone"}},"output":{"count":2,"item":"minecraft:redstone"}}
);

<recipetype:create:crushing>.addRecipe("dixon_mars_sand_crushing", 
[

<item:mekanism:dirty_dust_gold> % 2, 
<item:mekanism:dirty_dust_iron> % 6,
<item:moremekanismprocessing:dirty_dust_redstone> % 6,
<item:minecraft:glowstone_dust> % 2,
], 

<item:ad_astra:mars_sand>, 200);

#Molten Ostrum from Conglomerate
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_ostrum_from_conglomerate',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "ad_astra:conglomerate"
  },
  "result": {
    "amount": 45,
    "fluid": "tcintegrations:molten_ostrum"
  },
  "temperature": 425,
  "time": 47
}
);

# Getting Sulfur & Sulfuric Acid from Venus Sand via Chemical Reaction
<recipetype:mekanism:reaction>.addJsonRecipe("dixon_sulfur_from_venus",
{
"type":"mekanism:reaction",
"duration":100,
"fluidInput":{"amount":100,"tag":"minecraft:water"},
"gasInput":{"amount":100,"gas":"mekanism:oxygen"},
"gasOutput":{"amount":100,"gas":"mekanism:sulfuric_acid"},
"itemInput":{"amount":4,"ingredient":{"item":"ad_astra:venus_sand"}},
"itemOutput":{"item":"mekanism:dust_sulfur"}}
);

#Getting Calorite from infernal spires on venus
<recipetype:mekanism:dissolution>.addJsonRecipe("dixon_calorite_from_infernal_spire",
{"type":"mekanism:dissolution",
"gasInput":{"amount":1,"gas":"mekanism:sulfuric_acid"},
"itemInput":{"amount":5,"ingredient":{"item":"ad_astra:infernal_spire_block"}},
"output":{"amount":200,"chemicalType":"slurry","slurry":"moremekanismprocessing:dirty_calorite"}}
);


# Getting Netherite from Mercury
<recipetype:mekanism:metallurgic_infusing>.addJsonRecipe("dixon_netherite_from_mercury",
{
"type":"mekanism:metallurgic_infusing",
"chemicalInput":{"amount":10,"tag":"mekanism:refined_obsidian"},
"itemInput":{"amount":10,"ingredient":{"item":"ad_astra:mercury_cobblestone"}},
"output":{"item":"mekanism:dirty_netherite_scrap"}}
);

# Ostrum Rocket Engine
<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ostrum_rocket_engine',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "O": {
      "item": "minecraft:netherite_ingot"
    },
    "A": {
      "item": "ad_astra:ostrum_plate"
    },
    "N": {
      "item": "minecraft:nether_star"
    },
    "U": {
      "item": "mekanism:ultimate_thermodynamic_conductor"
    },
    "E": {
      "item": "ad_astra:steel_engine"
    }
  },
  "pattern": [
    " AAA ",
    "AAOAA",
    "AONOA",
    " AUA ",
    "AAEAA",  
  ],
  "result": {
    "count": 2,
    "item": "ad_astra:ostrum_engine"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_rocket_tier_3',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "C": {
      "item": "ad_astra:ostrum_plate"
    },
    "P": {
      "item": "mekanism:hdpe_sheet"
    },
    "E": {
      "item": "ad_astra:ostrum_engine"
    },
    "F": {
      "item": "ad_astra:rocket_fin"
    },
    "N": {
      "item": "ad_astra:rocket_nose_cone"
    },
    "I": {
      "item": "mekanism:steel_casing"
    },
    "T": {
      "item": "ad_astra:steel_tank"
    }
  },
  "pattern": [
    "   N   ",
    "  CCC  ",
    " CCPCC ",
    " CPIPC ",
    " CPIPC ",
    " CPIPC ",
    " CTCTC ",
    "FF E FF",
    "F     F",
   
  ],
  "result": {
    "count": 1,
    "item": "ad_astra:tier_3_rocket"
  }
});