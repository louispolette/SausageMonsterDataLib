/// IMPORT

BaseStepInterval = 75;

KillTimeMin = 80;   // AI 20
KillTimeMax = 120;  // AI 0

StepTimer = 0;
StepsDone = 0;
BaseTotalSteps = 5;

DoorClosedFrames = 0;
DoorOpenFrames = 0;

KnockDoorTime = 120;

EnterProgress = 0;
KnifeProgress = 0;

SpawnTimer = 1;

ArmOffsetX = 50;
ArmOffsetY = 0;

BodyOffsetX = 1856;
BodyOffsetY = 720;

HeadOffsetY = 0;

PowerDrain = 1;

StingerSound = undefined;

HeadXVel = 0;
HeadYVel = 0;

HeadChoppedAngularVel = 0;

ScaleFactor = 0.75;
SpriteIndex = 1;

DoorHasBeenOpenSinceAttackStart = false;

WalkBobbingAmplitude = 15;

ArmRaiseAmount = 20;
ArmRaiseFactor = 0;

HeadTurnAngularVel = 0;
HeadAngleOffset = 0;
HeadPeekGrowFactor = 0;

Phase = "Reset";
Frame = 0;

// Spawn bodyparts
Head = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
HeadChopped = instance_create_layer(-300, -300, "InFrontOf_Wall", oOfficeSprite);
Body = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
Arm = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);

// Debug stuff
dbg_view("SausageDebug", false);
DebugSection = dbg_section("Sausage");
dbg_watch(ref_create(self, "Phase"), "Phase");
dbg_watch(ref_create(self, "SpawnTimer"), "SpawnTimer");
dbg_watch(ref_create(self, "Frame"), "Frame");
dbg_slider(ref_create(self, "EnterProgress"), 0, 1);
dbg_watch(ref_create(self, "StepsDone"), "StepsDone");
dbg_watch(ref_create(self, "DoorHasBeenOpenSinceAttackStart"), "DoorHasBeenOpenSinceAttackStart");

// Sprites & Audio

// Change to use blend color like Big Top instead of sprite indexes for darkness
SPRITE_Head = skin_sprite(#s("SausageMonster_Head"), ID, get_sprite_filenames(1, 3)); // Temp
SPRITE_HeadChopped = skin_sprite(#s("SausageMonster_HeadChopped"), ID, "sprite_04.png");
SPRITE_Body = skin_sprite(#s("SausageMonster_Body"), ID, get_sprite_filenames(5, 6)); // Temp
SPRITE_Arm = skin_sprite(#s("SausageMonster_Arm"), ID, get_sprite_filenames(7, 8)); // Temp

SOUND_Step1 = skin_sound(#sfx("HeavyStep1"), ID, "sq_step1");
SOUND_Step2 = skin_sound(#sfx("HeavyStep2"), ID, "sq_step2");

SOUND_Stinger = skin_sound(#sfx("CreepyStinger"), ID, "sq_stinger");
SOUND_Knife = skin_sound(#sfx("PullOutKnife"), ID, "sq_knife");

SOUND_HeadChoppedVoice = skin_sound_generate_array([#voc("SausageChopped1"), #voc("SausageChopped2")], ID, "voc_headChoppedVoice");
SOUND_HeadChoppedGore = skin_sound(#sfx("HeadChoppedGore"), ID, "sq_headChoppedGore");

// Remember to delete sprites in cleanup

with (Head)
{
    DrawDepth = -1;
    sprite_index = other.SPRITE_Head;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (HeadChopped)
{
    DrawDepth = -1;
    sprite_index = other.SPRITE_HeadChopped;
    image_xscale = 1;
    image_yscale = 1;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (Body)
{
    DrawDepth = -3;
    sprite_index = other.SPRITE_Body;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (Arm)
{
    DrawDepth = -2;
    sprite_index = other.SPRITE_Arm;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}
