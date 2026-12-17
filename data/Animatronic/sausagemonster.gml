Name: "Sausage Monster",
Mechanic: "He will approach your right door making heavy footsteps. Close the door the moment you hear a knife sharpening noise to chop his head off. If you close early, he will hit the door and drain power",

Tips: ["All of his sound cues happen at a set rhythm, use this to predict exactly when to close the door", "He'll wait a few seconds before hitting the door when it is closed, you don't have to chop his head off immediatly", "You will lose more power each time he manages to hit the door", "He always takes the same amount of steps to get to your office"],

Tags: ["HasSP"/*, "SupportsSkins"*/],

JumpscareSprite: #s("Jumpscare_SausageMonster"),
SalvageSprite: #s("SausageMonster_SalvageLoc"),
Tile: #s("Tile_SausageMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Office", "Doors"],
SalvageValue: 1500,

Object: #o("SausageMonster"),

ExtrasRender: #FB("SausageMonster"),
ExtrasDesc: ["The chef of the pizza place, typically unseen. Most stay clear of him as he's quite unsettling due to his strange regrowable sausage for a \"head\".", "[iforgor]\nThe biggest dev gap between the characters so far, being around 6 months despite his sprites being done the same time as the rest, suppose we just took a long break\n\n[LoulouPopo]\nI kinda liked the idea of an animatronic that uses some sort of rythm in its mechanic, so I made it so that all his audio cues are triggered at the same interval, allowing you to predict when exactly you have to close the door.\nAlso fun fact : his footstep sound effect is taken from the devil butcher in Spooky Month 5 !"],

JumpscareTemplate: function(jumpID, jumpSprite) 
{
    return
    {
        JumpID: jumpID,
        JumpSprite: jumpSprite,
        JumpSide: 1,
        JumpSideVertical: -1
    }
},

JumpscareCount: 1,

Voicelines: 
{
	Selection: #voc("Sausage_Selection"),
    Deathcoin: #voc("Sausage_Deathcoin"),
    Ingame: [#voc("SausageChopped1"), #voc("SausageChopped2")],
},

Scream: #sfx("JumpscarePizza"),

Colors: ["Blue", "Brown", "Red"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "Anonymous VA",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 64