Name: "Mushroom Monster",
Mechanic: "A mushroom patroller will silently appear in your office, click it before it rings the alarm or close the doors to block her if you failed to do so",

Tips: ["You can still block her with the doors after the alarm is triggered. Keep her out until she gives up", "The mushroom patroller does not make any noise when it appears, pay attention when flipping down the monitor", "If the alarm is triggered again, she will make more attempts to enter than the last time", "She will immediatly give up chase if blocked by laser doors"],

Tags: ["HasSP", "SupportsSkins"],

JumpscareSprite: #s("Jumpscare_MushroomMonster"),
SalvageSprite: #s("MushroomMonster_SalvageLoc"),
Tile: #s("Tile_MushroomMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Office", "Point & Click", "Doors"],
SalvageValue: 1700,

Object: #o("MushroomMonster"),

ExtrasRender: #FB("MushroomMonster"),
ExtrasDesc: ["The leader of a Freddy's ripoff in some random tower. Far past her prime, she hates all sorts of sounds like her alarm clock, old Italian men, and goblin screeching. hearing any of these sounds will instantly send her into a fury as she tries to destroy anything making the sound... Regardless if its actually the source of the sound...", "[iforgor]\nThe first animatronic finished, also with one of the more complex gimmicks, she was originally going to have a gimmick kind of like the Biddybabs where you had to click on something on the cameras, but Loulou suggested it would make more sense to use the alarm guys that are a core mechanic of the original Pizza Tower level (and he wasn't comfortable adding more stuff to the already crowded cameras)\n\n[LoulouPopo]\nI did not have much modding experience on any game prior to working on this mod, but as it turns out you really just have to see how a game does things and use that as a reference for your own mechanics! This one in particular reuses parts of Withered Freddy and Toy Chica. Design-wise, the idea was to make her a way stricter version of Toy Chica but with a lesser punishement if you take too long as you can still block her with the doors"],

JumpscareTemplate: function(jumpID, jumpSprite) 
{
    return
    {
        JumpID: jumpID,
        JumpSprite: jumpSprite,
        JumpSide: jumpID == 0 ? -1 : 1,
        JumpSideVertical: -1
    }
},

JumpscareCount: 2,

Voicelines: 
{
	Selection: #voc("Mushroom_Selection"),
	DeathQuips: [#voc("Mushroom_Deathquip1"), #voc("Mushroom_Deathquip2"), #voc("Mushroom_Deathquip3"), #voc("Mushroom_Deathquip4"),],
	Deathcoin: #voc("Mushroom_Deathcoin")
},

Scream: #sfx("JumpscarePizza"),

Colors: ["Brown"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "Wojti",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 64