
#Gating for Iron Spellbooks mod behined Twilight Forest
import mods.create.CrushingManager;

##HOUSEKEEPING, REMOVING TF UNCRAFTING TABLE
craftingTable.removeByName("twilightforest:uncrafting_table");


#Remove original recipes from Iron Spellbooks
craftingTable.removeByName("irons_spellbooks:inscription_table");
craftingTable.removeByName("irons_spellbooks:graybeard_staff");
craftingTable.removeByName("irons_spellbooks:patchouli_book");
craftingTable.removeByName("irons_spellbooks:artificer_cane");
craftingTable.removeByName("irons_spellbooks:scroll_forge");
craftingTable.removeByName("irons_spellbooks:arcane_anvil");

#remove base createTFMG Galena Crushing recipe
<recipetype:create:crushing>.removeByInput(<item:tfmg:galena>);

#adding new recipes for Iron Spellbooks using Ironwood from Twilight Forest
craftingTable.addShaped("dixon_inscription_table", <item:irons_spellbooks:inscription_table>, [
    [<item:minecraft:air>, <item:minecraft:air>, <item:minecraft:book>],
    [<item:twilightforest:ironwood_ingot>, <item:twilightforest:ironwood_ingot>, <item:twilightforest:ironwood_ingot>],
    [<tag:items:minecraft:wooden_fences>, <item:minecraft:air>, <tag:items:minecraft:wooden_fences>]]);

craftingTable.addShaped("dixon_graybeard_staff", <item:irons_spellbooks:graybeard_staff>, [
    [<item:minecraft:air>, <item:minecraft:air>, <item:irons_spellbooks:arcane_essence>],
    [<item:minecraft:air>, <item:twilightforest:ironwood_shovel>, <item:minecraft:air>],
    [<item:minecraft:iron_ingot>, <item:minecraft:air>, <item:minecraft:air>]]);

craftingTable.addShaped("dixon_ironspell_patchouli_book", <item:patchouli:guide_book>.withTag({"patchouli:book": "irons_spellbooks:iss_guide_book"}), [
    [<item:minecraft:chain>, <item:minecraft:air>, <item:minecraft:air>],
    [<item:twilightforest:liveroot>, <item:minecraft:book>, <item:irons_spellbooks:arcane_essence>],
    [<item:minecraft:chain>, <item:minecraft:air>, <item:minecraft:air>]]);

#Artificer cane now needs electrum. Gating behind crushing wheels (or a foundry, technically)
craftingTable.addShaped("dixon_ironspell_artificer_cane", <item:irons_spellbooks:artificer_cane>, [
    [<item:minecraft:air>, <item:minecraft:amethyst_shard>, <item:minecraft:crimson_planks>],
    [<item:minecraft:air>, <item:minecraft:crimson_planks>, <item:createaddition:electrum_ingot>],
    [<item:minecraft:crimson_planks>, <item:createaddition:electrum_ingot>, <item:minecraft:air>]]);

#gated scrollforge behind  undergarden & alloying
craftingTable.addShaped("dixon_ironspell_scroll_forge", <item:irons_spellbooks:scroll_forge>, [
    [<item:minecraft:polished_deepslate>, <item:minecraft:polished_deepslate>, <item:minecraft:polished_deepslate>],
    [<item:minecraft:air>, <item:undergarden:utherium_crystal>, <item:minecraft:air>],
    [<item:minecraft:crying_obsidian>, <item:createaddition:electrum_ingot>, <item:minecraft:crying_obsidian>]]);

#Adding TFMG Galena crushing recipe that gives lead nuggets and silver nuggets as byproducts. Adding another path to electrum.
<recipetype:create:crushing>.addRecipe("dixon_leadcrushing_withsilver", [<item:create:crushed_raw_lead> % 40, (<item:tfmg:lead_nugget> * 2) % 10, <item:moremekanismprocessing:silver_nugget> % 10], <item:tfmg:galena>, 100);

#gated arcane anvil behined aether and alloying
craftingTable.addShaped("dixon_ironspell_arcane_anvil", <item:irons_spellbooks:arcane_anvil>, [
    [<item:minecraft:amethyst_block>, <item:minecraft:amethyst_block>, <item:minecraft:amethyst_block>],
    [<item:minecraft:air>, <item:createaddition:electrum_ingot>, <item:minecraft:air>],
    [<item:aether:ambrosium_block>, <item:minecraft:anvil>, <item:aether:ambrosium_block>]]);

#<item:patchouli:guide_book>.withTag({"patchouli:book": "irons_spellbooks:iss_guide_book"})

