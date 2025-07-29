<!-- order: 2 -->

# General

## bellCurveMaxPasses - int

Controls the maximum amount of attempts for quests to land between their minimum and maximum value, if it reaches this amount of attempts it will just assign the quest average.

There's probably no need to touch this but I made it editable just in case anyone had any weird uses with the quest cap generation system.

Check DataTypes/Quests/CalcQuestCap to see it's usage

**// TODO: Link to that page once it exists**

## validateLootTables - boolean

If this is true, the server will verify that `slayerquests:tier_loot/tiername` exists for every registered tier name.

There's probably no reason to touch this but I left the option in case of any uses I didn't predict. 
If you set this to false there is a chance of un-expected behaviour reaching end users.

Check JsonProcessing/ValidateTierLoot to see what is run when this is true.

**// TODO: Link to that page once it exists**

## sendQuestReminder - boolean

If true, players will be sent a reminder about their current quest when they connect to the server.

If the player has a quest but it is incomplete, they will receive the message `Reminder, you still need to kill {questCap - questCurrent} {questMob}s`

If the player has a quest which is completed, they will receive `You have a completed quest to hand in`

# Nitwit quest giver

## enableNitwitQuests - boolean

Enables the built in quest giving interaction when right clicking Nitwits, should be false if this mod is present for library purposes.

See [Nitwit Behaviour](Nitwit-Behaviour) to understand the built in system


## enableNitwitBehaviourExtension - boolean

Allows LivingEntitys with the EXTENDS_NITWIT_BEHAVIOUR attachment to use the built in Nitwit quest giving behaviour.

This is intended as the easiest way for someone with no code knowledge to add their own quest giver.

See [Nitwit Behaviour](Nitwit-Behaviour) to understand the built in system

See [LibraryUsage/SuperSimple](Super-Simple#extending-the-nitwit-behaviour) to make your own mob extend the nitwit behaviour


## tierLevelThresholds - List\<Integer\>
**// This is likely to be moved to general and have functions added to the library in future versions**

A list used to map each tier to a Slayer Level where it is unlocked, if there are less thresholds than tiers then all remaining tiers are assigned to the rightmost threshold.

The list is processed by getting the top most tier in slayerquests.json and assigning it to the first Integer in this list then continuing along both lists.

See [NitwitBehaviour](Nitwit-Behaviour)/CalculatePossibleTiers to see where this is used

See JsonProcessing/MainProcessing to see where this is allocated to each tier

**// TODO: Link to that page once it exists**

## questTimoutTicks - int

Determines how long a quest offer is valid for.
If someone attempts to accept a quest when more ticks than the set amount have passed, it will instead return an error message that the offer expired.

See [Nitwit Behaviour](Nitwit-Behaviour)/AcceptingQuest to see where this is used

**// TODO: Link to that page once it exists**



