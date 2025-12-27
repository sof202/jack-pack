#remove vanilla CC computer recipes
craftingTable.removeByName("computercraft:computer_normal");
craftingTable.removeByName("computercraft:pocket_computer_normal");
craftingTable.removeByName("computercraft:computer_advanced");
craftingTable.removeByName("computercraft:pocket_computer_advanced");


#computers now require circuit boards
craftingTable.addShaped("dixon_computer_normal", <item:computercraft:computer_normal>, [
    [<tag:items:forge:stone>, <tag:items:forge:stone>, <tag:items:forge:stone>],
    [<tag:items:forge:stone>, <item:tfmg:circuit_board>, <tag:items:forge:stone>],
    [<tag:items:forge:stone>, <tag:items:forge:glass_panes>, <tag:items:forge:stone>]]);


#pocket computers are gained by crushing big computers, becasue why not
<recipetype:create:crushing>.addRecipe("dixon_pocket_computer_normal", 
[
<item:computercraft:pocket_computer_normal> * 4, 
], 
<item:computercraft:computer_normal>, 200);