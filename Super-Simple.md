<!-- order: 201 -->

# Extending the Nitwit behaviour

The easiest way to make one of your mobs a quest giver is by just making it use the basic Nitwit behaviour.

You can do this with the ```DoMakeLivingEntityExtendNitwitBehaviour(LivingEntity)``` function from ```net.tazgirl.slayerquests.SlayerQuestLibraryFuncs```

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

### 2) Add dependency maven

// TODO: Swap for Modrinth Maven when that project is approved

Add this to `dependencies{}` in `build.gradle`:

```gradle
implementation "curse.maven:slayer-quests-1313183:6823239"
```

### 3) Add Curse Maven

Add this to `repositories{}` in `build.gradle`:

```
maven
    {
        url "https://cursemaven.com"
    }
```


### 4) You can now use the library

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

