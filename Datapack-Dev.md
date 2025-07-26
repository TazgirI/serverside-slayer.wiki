<!-- order: 3 -->

## Quests
This mod mainly relies on 1 json file located at slayerquests:slayerquests (creatively named, I know).

That json is structured as:

```jsonc
{
  // You cannot change the name of this object
  "tiers":
  {
    // A loot table MUST exist at "slayerquests:tier_loot/tiername" or a runtime exception will be thrown
    "Any tier name here":
    {
      // You can have as many quests with unique names as you like in a tier
      "Any quest name here":
      {
        // None of these variable names can be changed
        "mobID": "", // This must be the namespace and ID of a registered LivingEntity i.e "minecraft:cow"
        "questAverage": 0, // Quests generate their cap on a bell curve focussed on "questAverage",
        "questSkew": 0, // varied by "questSkew",
        "questMax": 0,// and is re-calculated if it isn't within the bounds of "questMax" or "questMin"
        "questMin": 0,
        "slayerExpPerMob": 0, // The player is granted this * the calculated questCap when they hand in the quest
        "lootRolls": 1, // How many times the reqard loot table is rolled, the built in loot tables have mulltiple rolls already
        "lootOverrideDirectory" : "" // Allows you to change which loot table the player is rewarded from, if left as "" the default tier loot table will be applied
      }
    },
    // The built in Nitwit quest giving can handle an infinite number of tiers as long as you configure the right amount of tier level bounds in the config
    // If you are using an addon that uses this mod as a library, check how many tiers that can use as they may have a limit
    "Any other tier name here": {} 
  }
}
```


## Additional work in progress data implementation

```
- Quests that are automatically disabled/enabled based on game stages or other triggers
- Mobs that can only be attacked when you have a quest
- Loot table functions that allow you to fetch the players slayer level 
- // TODO: Change the context in the default loot method so it provides the player being rewarded
```