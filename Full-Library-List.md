<!-- order: 202 -->

This should not be seen as an alternative to proper documentation but it makes the library accessible while said proper documentation is being worked on

# Data Classes

## Quest

`SlayerQuestLibraryFuncs.Quest` is a publicly accessible static class that all quests in `slayerquests.json` are converted into.

Each quest contains:


`String name;` // The name of the quest, potential desync with `Tier.validQuestNames` if you mess around with this variable

`String tier;` // Which `SlayerQuestLibraryFuncs.Tier` this quest belongs to

`public String mob;` // The mob this quest is for, in the format "minecraft:magma_cube"

`public int mean;` // The average amount of mobs this quest expects you to kill

`public int skew;` // An amount that is randomly lowered/raised from the mean based on a bell curve

`public float expPerMob;` // How much SlayerExp the player gets for completing this quest, per mob

`public int min;` // If the skew being applied to this quests mean results below min, it attempts another roll based on [bellCurveMaxPasses](Config#bellcurvemaxpasses--int)

`public int max;` // If the skew being applied to this quests mean results above max, it attempts another roll based on [bellCurveMaxPasses](Config#bellcurvemaxpasses--int)

`public int lootRolls;` // How many times the provided loot table should be rolled on quest completion

`public ResourceLocation lootLocation;` // The loot table that is rolled on quest completion

See [DatapackDev/Quests](Datapack-Dev#quests) for the json side of quests