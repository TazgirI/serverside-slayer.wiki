<!-- order: 102 -->

## Equations

Converting a level to it's exp is done through the following equation:

```java
level += 3;
return (int) Math.round(((Math.pow(level, 1.5) + 2.4 * level) * level / 50) + (Math.min(level, 7) * 3));
```

Or in more standard notation:

<img width="537" height="125" alt="image" src="https://github.com/user-attachments/assets/dea4b264-e934-42be-8903-bd21e6ab1295" />

(where y = level and x = exp)

Trying to invert the equation proved really hard so the function to turn exp into a level simply checks for gaps in the [Exp Totals](https://github.com/TazgirI/serverside-slayer/wiki/Slayer-EXP-and-Levels#exp-totals) 

```java
for(i < 100)
{
    if(exp < ExpTotalList(i))
    {
        return i + 1;
    }
}
return 100;
```

## Exp totals

On server start, it caches a list of level boundaries by cumulatively adding the list so that

```java
levelBoundries(n) = equation(1) + equation(2) ...+ equation(n)
```

By default, that list ends up looking like this, the numbers in the brackets are to show the amount of exp between levels

<details>
<summary> Exp Totals List </summary>
<per>

```
13  (13)
30  (17)
51  (21)
77  (26)
105  (28)
135  (30)
167  (32)
202  (35)
240  (38)
281  (41)
326  (45)
375  (49)
429  (54)
488  (59)
552  (64)
622  (70)
698  (76)
781  (83)
871  (90)
968  (97)
1073  (105)
1187  (114)
1309  (122)
1441  (132)
1583  (142)
1735  (152)
1898  (163)
2072  (174)
2258  (186)
2456  (198)
2667  (211)
2892  (225)
3131  (239)
3384  (253)
3652  (268)
3936  (284)
4236  (300)
4553  (317)
4887  (334)
5239  (352)
5610  (371)
6000  (390)
6410  (410)
6840  (430)
7291  (451)
7763  (472)
8258  (495)
8775  (517)
9316  (541)
9881  (565)
10471  (590)
11086  (615)
11727  (641)
12395  (668)
13090  (695)
13813  (723)
14565  (752)
15346  (781)
16157  (811)
16999  (842)
17872  (873)
18777  (905)
19715  (938)
20686  (971)
21692  (1006)
22732  (1040)
23808  (1076)
24920  (1112)
26070  (1150)
27257  (1187)
28483  (1226)
29748  (1265)
31053  (1305)
32399  (1346)
33787  (1388)
35217  (1430)
36690  (1473)
38207  (1517)
39769  (1562)
41376  (1607)
43029  (1653)
44729  (1700)
46477  (1748)
48273  (1796)
50119  (1846)
52015  (1896)
53962  (1947)
55960  (1998)
58011  (2051)
60115  (2104)
62273  (2158)
64486  (2213)
66755  (2269)
69081  (2326)
71464  (2383)
73906  (2442)
76407  (2501)
78968  (2561)
81590  (2622)
84274  (2684)
```
</per>
</details>


## Balancing

The default quests balance their exp amounts based on the average amount of quests it will take to reach the next tier

* Tier 1: 13 exp average, 5 quests
* Tier 2: 22 exp average, 9 quests
* Tier 3: 64 exp average, 20 quests
* Tier 4: 250 exp average, 33 quests
* Tier 5: 597 exp average, 40 quests
* Tier 6: 1000 exp average, 50 quests to reach max level
