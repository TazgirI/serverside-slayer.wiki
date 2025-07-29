<!-- order: 202 -->

This should not be seen as an alternative to proper documentation but it makes the library accessible while said proper documentation is being worked on

For use of library usage I used a particular naming convention for functions:

- `Get` are functions that fetch something such as `GetQuestState(Player)` 
- `Calc` are functions pre-made to calculate things specific to the library such as `CalcLevelToExp(int)` 
- `Do` are functions meant to perform actions specific to the library; usually setting data values. All `Do` functions are `voids` or `booleans` depending on if they need to return a success/failure, `DoAttemptRewardQuest(ServerPlayer, Boolean)` is an example of this
- `GetRandom` are all functions that return a random result such as `GetRandomQuestObjectFromTier(String)`

This naming convention is entirely to make it more fluid to find what you need just by typing `SlayerQuestLibraryFuncs.`


# Data Classes

## Quest

`SlayerQuestLibraryFuncs.Quest` is a publicly accessible static class that all quests in `slayerquests.json` are converted into.

Each quest contains:

<details>
<summary> Variables </summary>

`String name;` // The name of the quest, potential desync with `Tier.validQuestNames` if you mess around with this variable

`String tier;` // Which `SlayerQuestLibraryFuncs.Tier` this quest belongs to

`public String mob;` // The mob this quest is for, in the format `"minecraft:magma_cube"`

`public int mean;` // The average amount of mobs this quest expects you to kill

`public int skew;` // An amount that is randomly lowered/raised from the mean based on a bell curve

`public float expPerMob;` // How much SlayerExp the player gets for completing this quest, per mob

`public int min;` // If the randomised skew being applied to this quests mean results below min, it attempts another roll based on [bellCurveMaxPasses](Config#bellcurvemaxpasses--int)

`public int max;` // If the randomised skew being applied to this quests mean results above max, it attempts another roll based on [bellCurveMaxPasses](Config#bellcurvemaxpasses--int)

`public int lootRolls;` // How many times the provided loot table should be rolled on quest completion

`public ResourceLocation lootLocation;` // The loot table that is rolled on quest completion

</details>

<details open>
<summary> Functions </summary>

### `CalcQuestCap()` - int

Performs the bell curve calculation for the quest objects variables and returns an int for use as a questCap

### `SetLootDirectory(String, MinecraftServer)` - bool

Attempts to set the quests lootLocation to the provided string.

Is primarily used during the json processing but is publicly accessible if needed.

Returns `true` if the ResourceLocation was correctly parsed as a loot table OR if the string was `""` and the default tier loot was used.

Returns `false` if the string was NOT `"` AND could not be parsed as a ResourceLocation that pointed to a loot table

### `GrantToPlayer(Player)` - void

Runs `DoSetPlayerQuest(player, this)` 

Primarily exists for one-liner purposes and because being able to write `Quest.GrantToPlayer()` felt good

</details>

See [DatapackDev/Quests](Datapack-Dev#quests) for the json side of quests