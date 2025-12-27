craftingTable.removeByName("bedrock_breaker:bedrockbreakerrecipe");


<recipetype:create:mechanical_crafting>.addJsonRecipe('dixon_bedrock_breaker',

    {
  "type": "create:mechanical_crafting",
  "acceptMirrored": false,
  "key": {
    "N": {
      "item": "minecraft:netherite_block"
    },
    "C": {
      "tag": "forge:ingots/calorite"
    },
    "M": {
      "item": "ae2:matter_ball"
    },
    "D": {
      "item": "minecraft:diamond"
    }
  },
  "pattern": [
    " CCC ",
    "CNMNC",
    "CNMNC",
    "CNMNC",
    "CNMNC",
    " CDC ",  
  ],
  "result": {
    "count": 1,
    "item": "bedrock_breaker:bedrockbreaker"
  }
});
