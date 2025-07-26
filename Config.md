## General

### bellCurveMaxPasses - int

Controls the maximum amount of attempts for quests to land between their minimum and maximum value, if it reaches this amount of attempts it will just assign the quest average.

There's probably no need to touch this but I made it editable just in case anyone had any weird uses with the quest cap generation system.

Check DataTypes/Quests/CalcQuestCap to see it's usage

// TODO: Link to that page once it exists

### validateLootTables - boolean

If this is true, the server will verify that "slayerquests:tier_loot/tiername" exists for every registered tier name.

There's probably no reason to touch this but I left the option in case of any uses I didn't predict. 
If you set this to false there is a chance of un-expected behaviour reaching end users.

Check JsonProcessing/ValidateTierLoot to see what is run when this is true.

// TODO: Link to that page once it exists

## Nitwit quest giver

### enableNitwitQuests - boolean

Enables the quest giving interaction when right clicking Nitwits 

### tierLevelThresholds - List<Integer>

### questTimoutTicks - int

### sendQuestReminder - boolean