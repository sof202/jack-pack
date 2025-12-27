

#Making Aluminum from Bauxite Powder, bypassing TFMG Chemical Vat
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_aluminum_from_bauxite_powder',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "tfmg:bauxite_powder"
  },
  "result": {
    "amount": 40,
    "fluid": "tconstruct:molten_aluminum"
  },
  "temperature": 425,
  "time": 47
}
);

#adding in missing crushed raw ore melting recipes for misc ores
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_crushed_osmium',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "create:crushed_raw_osmium"
  },
  "result": {
    "amount": 120,
    "fluid": "tconstruct:molten_osmium"
  },
  "temperature": 975,
  "time": 47
}
);
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_crushed_tin',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "create:crushed_raw_tin"
  },
  "result": {
    "amount": 120,
    "fluid": "tconstruct:molten_tin"
  },
  "temperature": 225,
  "time": 47
}
);
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_crushed_lead',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "create:crushed_raw_lead"
  },
  "result": {
    "amount": 120,
    "fluid": "tconstruct:molten_lead"
  },
  "temperature": 330,
  "time": 47
}
);
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_crushed_uranium',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "create:crushed_raw_uranium"
  },
  "result": {
    "amount": 120,
    "fluid": "tconstruct:molten_uranium"
  },
  "temperature": 830,
  "time": 47
}
);
<recipetype:tconstruct:melting>.addJsonRecipe('dixon_melting_crushed_nickel',
{
  "type": "tconstruct:melting",
  "ingredient": {
    "item": "create:crushed_raw_nickel"
  },
  "result": {
    "amount": 120,
    "fluid": "tconstruct:molten_nickel"
  },
  "temperature": 830,
  "time": 47
}
);
