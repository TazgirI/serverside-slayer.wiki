<!-- order: 201 -->

# Extending the Nitwit behaviour

The easiest way to make one of your mobs a quest giver is by just making it use the basic Nitwit behaviour.

You can do this with the ```DoMakeLivingEntityExtendNitwitBehaviour(LivingEntity)``` function from ```net.tazgirl.slayerquests.SlayerQuestLibraryFuncs```

This guide is assuming minimal or no programming knowledge so it's accessible to people just trying to add quest functionality to a model.

## With an ide

### 1) Declare mod dependency

Add the following to your `neoforge.mods.toml` at the bottom where the other dependencies are:

```toml
[[dependencies.${mod_id}]]
modId="slayerquests"
type="required"
versionRange="1.1.1"
ordering="AFTER"
side="BOTH"
```

For example in the template Neoforge project:

<img width="447" height="333" alt="image" src="https://github.com/user-attachments/assets/aefa5aa3-b48d-4a52-867f-3f0cb24c1cb4" />


### 2) Add dependency maven

// TODO: Swap for Modrinth Maven when that project is approved

Add this to `dependencies{}` in `build.gradle`:

```gradle
implementation "curse.maven:slayer-quests-1313183:6823239"
```

For example in the template Neoforge project:

<img width="571" height="104" alt="image" src="https://github.com/user-attachments/assets/e6b2fbd0-a03a-4b8e-8856-2b83c3414f33" />


### 3) Add Curse Maven

Add this to `repositories{}` in `build.gradle`:

```gradle
maven
{
    url "https://cursemaven.com"
}
```

For example in the template Neoforge project:

<img width="367" height="176" alt="image" src="https://github.com/user-attachments/assets/4a235cc5-11ff-4471-bee9-0c2db23070a0" />

### 4) Reload the gradle project

On IntelliJ it's this button:

<img width="353" height="166" alt="image" src="https://github.com/user-attachments/assets/38b47d65-60e5-4128-ab90-ae631ede50ea" />

On a different ide you'll have to find the button yourself (sorry)

### 5) You can now use the library

Put `import net.tazgirl.slayerquests.SlayerQuestLibraryFuncs` at the top of your entity class

Then you can add this within your entity which will make your entity become a quest giver when it spawns:

```java
@Override
public SpawnGroupData finalizeSpawn(LevelAccessor levelAccesor, DifficultyInstance difficultyInstance, MobSpawnType mobSpawnType, @Nullable SpawnGroupData spawnGroupData, @Nullable CompoundTag compoundTag) 
{
    SpawnGroupData spawnGroupData = super.finalizeSpawn(levelAccesor, difficultyInstance, mobSpawnType, spawnGroupData, compoundTag);

    SlayerQuestLibraryFuncs.DoMakeLivingEntityExtendNitwitBehaviour(this)

    return spawnGroupData;
}
```

If you want to make a LivingEntity that isn't yours a quest giver on spawn you could do something like this... just replace the Dolphin:

```java
@SubscribeEvent
public static void LivingEntitySpawned(EntityJoinLevelEvent event)
{
    Entity entity = event.getEntity();

    if(entity instanceof Dolphin)
    {
        SlayerQuestsLibraryFuncs.DoMakeLivingEntityExtendNitwitBehaviour((LivingEntity) entity);
    }

}
```
