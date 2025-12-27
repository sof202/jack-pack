craftingTable.removeByName("immersive_aircraft:engine");
craftingTable.removeByName("immersive_aircraft:boiler");
craftingTable.removeByName("immersive_aircraft:biplane");
craftingTable.removeByName("immersive_aircraft:airship");
craftingTable.removeByName("immersive_aircraft:gyrodyne");
craftingTable.removeByName("immersive_machinery:tunnel_digger");
craftingTable.removeByName("immersive_machinery:copperfin");

  craftingTable.addShaped("dixon_ia_boiler", <item:immersive_aircraft:boiler>, [
    [<item:minecraft:copper_ingot>, <item:minecraft:copper_ingot>, <item:minecraft:copper_ingot>],
    [<item:minecraft:copper_ingot>, <item:minecraft:air>, <item:minecraft:copper_ingot>],
    [<tag:items:forge:plates/steel>, <item:create:blaze_burner>, <tag:items:forge:plates/steel>]]);

  
  <recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ia_engine',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "B": {
      "item": "immersive_aircraft:boiler"
    },
    "A": {
      "item": "tfmg:aluminum_sheet"
    },
    "P": {
      "item": "minecraft:piston"
    },
    "R": {
      "item": "create:shaft"
    },
    "S": {
      "item": "tfmg:steel_mechanism"
    }
  },
  "pattern": [
    " AAA ",
    "APPPR",
    "ASBSA",
    " AAA ",
  ],
  "result": {
    "count": 1,
    "item": "immersive_aircraft:engine"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ia_plane',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "H": {
      "item": "immersive_aircraft:hull"
    },
    "P": {
      "item": "immersive_aircraft:propeller"
    },
    "E": {
      "item": "immersive_aircraft:engine"
    },
    "C": {
      "tag": "forge:chests/wooden"
    },
    "S": {
      "tag": "create:seats"
    }
  },
  "pattern": [
    "    H H ",
    " H  H H ",
    "HHHCSHEP",
    " H  H H ",
    "    H H ",
  ],
  "result": {
    "count": 1,
    "item": "immersive_aircraft:biplane"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ia_airship',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "H": {
      "item": "immersive_aircraft:hull"
    },
    "L": {
      "item": "immersive_aircraft:sail"
    },
    "E": {
      "item": "immersive_aircraft:engine"
    },
    "C": {
      "tag": "forge:chests/wooden"
    },
    "S": {
      "tag": "create:seats"
    }
    ,
    "R": {
      "tag": "forge:rope"
    },
    "P": {
      "item": "immersive_aircraft:propeller"
    },
  },
  "pattern": [
    "LLLLLL ",
    "LLLLLL ",
    "R    R ",
    "H SC EP",
    "HHHHHH ",
  ],
  "result": {
    "count": 1,
    "item": "immersive_aircraft:airship"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ia_tunnel_digger',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "H": {
      "tag": "forge:storage_blocks/steel"
    },
    "B": {
      "item": "create:belt_connector"
    },
    "E": {
      "item": "immersive_aircraft:engine"
    },
    "C": {
      "tag": "forge:chests/wooden"
    },
    "S": {
      "tag": "create:seats"
    }
    ,
    "R": {
      "item": "tfmg:rubber_sheet"
    },
    "D": {
      "item": "create:mechanical_drill"
    },
  },
  "pattern": [
    " S   HHD ",
    "RRRCCHHDD",
    "HHEEHHHD ",
    "BBBBBBBB ",
  ],
  "result": {
    "count": 1,
    "item": "immersive_machinery:tunnel_digger"
  }
});

<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_ia_copper_fin',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "L": {
      "item": "minecraft:lever"
    },
    "P": {
      "item": "immersive_aircraft:propeller"
    },
    "E": {
      "item": "immersive_aircraft:engine"
    },
    "S": {
      "tag": "forge:plates/steel"
    },
    "X": {
      "tag": "create:seats"
    },
    "R": {
      "item": "tfmg:rubber_sheet"
    },
    "C": {
      "item": "minecraft:copper_ingot"
    },
    "T": {
      "item": "create:copper_backtank"
    },
    "G": {
      "item": "minecraft:glass_pane"
    },
    "O": {
      "item": "minecraft:conduit"
    },
  },
  "pattern": [
    "   CCC  ",
    "  CRRRC ",
    " TR   RG",
    "PEROXLCG",
    " CSSSSSC",
    "  CCCCC ",
  ],
  "result": {
    "count": 1,
    "item": "immersive_machinery:copperfin"
  }
});