##REMOVING MEKANISM RECIPES TO GATE PROGRESSION
import mods.create.SequencedAssemblyManager;
craftingTable.removeByName("mekanism:steel_casing");
craftingTable.removeByName("mekanismgenerators:generator/heat");
craftingTable.removeByName("mekanism:metallurgic_infuser");
craftingTable.removeByName("mekanism:transmitter/universal_cable/basic");
craftingTable.removeByName("mekanism:transmitter/mechanical_pipe/basic");
craftingTable.removeByName("mekanism:transmitter/pressurized_tube/basic");
craftingTable.removeByName("mekanism:transmitter/logistical_transporter/basic");
craftingTable.removeByName("mekanism:transmitter/thermodynamic_conductor/basic");

craftingTable.addShaped("dixon_steel_casing", <item:mekanism:steel_casing>, [
    [<tag:items:forge:ingots/steel>, <tag:items:forge:glass/silica>, <tag:items:forge:ingots/steel>],
    [<tag:items:forge:glass/silica>, <item:tfmg:circuit_board>, <tag:items:forge:glass/silica>],
    [<tag:items:forge:ingots/steel>, <tag:items:forge:glass/silica>, <tag:items:forge:ingots/steel>]]);

craftingTable.addShaped("dixon_heat_generator", <item:mekanismgenerators:heat_generator>, [
    [<item:minecraft:iron_ingot>, <item:minecraft:iron_ingot>, <item:minecraft:iron_ingot>],
    [<tag:items:minecraft:planks>, <item:mekanism:steel_casing>, <tag:items:minecraft:planks>],
    [<tag:items:forge:ingots/steel>, <item:minecraft:furnace>, <tag:items:forge:ingots/steel>]]);

craftingTable.addShaped("dixon_metallurgic_infuser", <item:mekanism:metallurgic_infuser>, [
    [<tag:items:forge:ingots/steel>, <item:minecraft:furnace>, <tag:items:forge:ingots/steel>],
    [<item:minecraft:redstone>, <item:mekanism:steel_casing>, <item:minecraft:redstone>],
    [<tag:items:forge:ingots/steel>, <item:minecraft:furnace>, <tag:items:forge:ingots/steel>]]);

##Adding mekanism shortcuts
craftingTable.addShaped("dixon_easy_circuit_board", <item:tfmg:circuit_board>, [
    [<item:minecraft:air>, <item:ae2:logic_processor>, <item:minecraft:air>],
    [<item:minecraft:air>, <item:mekanism:advanced_control_circuit>, <item:minecraft:air>],
    [<item:minecraft:air>, <item:tfmg:empty_circuit_board>, <item:minecraft:air>]]);

<recipetype:mekanism:metallurgic_infusing>.addJsonRecipe("dixon_quartz_to_silicon",

    {"type":"mekanism:metallurgic_infusing","chemicalInput":{"amount":10,"tag":"mekanism:carbon"},"itemInput":{"ingredient":{"item":"mekanism:dust_quartz"}},"output":{"item":"tfmg:silicon_ingot"}}

);

<recipetype:mekanism:sawing>.addJsonRecipe("dixon_tfmg_silicon_to_ae2_silicon",
{"type":"mekanism:sawing","input":{"ingredient":{"item":"tfmg:silicon_ingot"}},"mainOutput":{"count":5,"item":"ae2:silicon"}}
);

<recipetype:mekanism:combining>.addJsonRecipe("dixon_easy_rubber",
{"type":"mekanism:combining","extraInput":{"ingredient":{"tag":"forge:dusts/sulfur"}},"mainInput":{"amount":8,"ingredient":{"tag":"forge:slimeballs"}},"output":{"count":4,"item":"tfmg:rubber_sheet"}}
);

<recipetype:mekanism:enriching>.addJsonRecipe("dixon_easy_plastic",
{"type":"mekanism:enriching","input":{"ingredient":{"item":"tfmg:rubber_sheet"}},"output":{"item":"tfmg:plastic_sheet"}}
);


<recipetype:create:sequenced_assembly>.addJsonRecipe("dixon_basic_universal_cable",
    
{
  "type": "create:sequenced_assembly",
  "ingredient": {
    "item": "tfmg:plastic_pipe"
  },
  "loops": 1,
  "results": [
    {
      "item": "mekanism:basic_universal_cable",
      "count": 10
    }
  ],
  "sequence": [
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:alloy_infused"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:pressing",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    }
  ],
  "transitionalItem": {
    "item": "tfmg:plastic_pipe"
  }
}
);

<recipetype:create:sequenced_assembly>.addJsonRecipe("dixon_basic_logistical_transporter",
    
{
  "type": "create:sequenced_assembly",
  "ingredient": {
    "item": "tfmg:plastic_pipe"
  },
  "loops": 1,
  "results": [
    {
      "item": "mekanism:basic_logistical_transporter",
      "count": 10
    }
  ],
  "sequence": [
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:basic_control_circuit"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:pressing",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    }
  ],
  "transitionalItem": {
    "item": "tfmg:plastic_pipe"
  }
}
);

<recipetype:create:sequenced_assembly>.addJsonRecipe("dixon_basic_mechanical_pipe",
    
{
  "type": "create:sequenced_assembly",
  "ingredient": {
    "item": "tfmg:plastic_pipe"
  },
  "loops": 1,
  "results": [
    {
      "item": "mekanism:basic_mechanical_pipe",
      "count": 10
    }
  ],
  "sequence": [
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:basic_control_circuit"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
     {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "minecraft:bucket"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:pressing",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    }
  ],
  "transitionalItem": {
    "item": "tfmg:plastic_pipe"
  }
}
);

<recipetype:create:sequenced_assembly>.addJsonRecipe("dixon_basic_pressurized_tube",
    
{
  "type": "create:sequenced_assembly",
  "ingredient": {
    "item": "tfmg:plastic_pipe"
  },
  "loops": 1,
  "results": [
    {
      "item": "mekanism:basic_pressurized_tube",
      "count": 10
    }
  ],
  "sequence": [
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:basic_control_circuit"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
     {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:structural_glass"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:pressing",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    }
  ],
  "transitionalItem": {
    "item": "tfmg:plastic_pipe"
  }
}
);

<recipetype:create:sequenced_assembly>.addJsonRecipe("dixon_basic_thermodynamic_conductor",
    
{
  "type": "create:sequenced_assembly",
  "ingredient": {
    "item": "tfmg:plastic_pipe"
  },
  "loops": 1,
  "results": [
    {
      "item": "mekanism:basic_thermodynamic_conductor",
      "count": 10
    }
  ],
  "sequence": [
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "mekanism:basic_control_circuit"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
     {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "item": "minecraft:copper_ingot"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:deploying",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        },
        {
          "tag": "forge:ingots/steel"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    },
    {
      "type": "create:pressing",
      "ingredients": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ],
      "results": [
        {
          "item": "tfmg:plastic_pipe"
        }
      ]
    }
  ],
  "transitionalItem": {
    "item": "tfmg:plastic_pipe"
  }
}
);

#seeding salt production with a ghast tear
furnace.addRecipe("dixon_salt_from_ghast", <item:mekanism:salt>, <item:minecraft:ghast_tear>, 1.0, 30);

#using salt and water to make brine
<recipetype:create:mixing>.addJsonRecipe('dixon_createmod_brine',

{
  "type": "create:mixing",
  "ingredients": [
    {
      "item": "mekanism:salt"
    },
    {
      "fluid": "minecraft:water",
      "amount": 1000
    }
  ],
  "results": [
    {
      "fluid": "mekanism:brine",
      "amount": 50
    }
  ],
  "heatRequirement": "heated"
}
);

#half the brine needs to go into regen to make salt again
<recipetype:create:mixing>.addJsonRecipe('dixon_createmod_salt_regen',

{
  "type": "create:mixing",
  "ingredients": [
    {
      "fluid": "mekanism:brine",
      "amount": 25
    }
  ],
  "results": [
    {
      "item": "mekanism:salt",
      "amount": 1
    }
  ],
  "heatRequirement": "superheated"
}
);





