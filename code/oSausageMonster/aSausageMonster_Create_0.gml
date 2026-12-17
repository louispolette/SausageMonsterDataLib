/// IMPORT

SpawnFrame = -650;
BaseAlarmDelay = 90;
BaseDoorDelay = 0;

NormalKillTime = 40;
TiredKillTime = 70;

KillTimer = 0;
DoorTimer = 0;

Delay = 0;
AlarmDelay = BaseAlarmDelay;

StepTimer = 80;

AlarmOn = false;
IsTired = false;
IsRunning = false;
EnableSpeedUp = false;

StartFrame = -760;
EndFrame = 600;
ScheduledKnocks = 0;
DoneKnocks = 0;
AlarmTriggeredAmount = 0;

//MinionPosition = 0;       Is this even used ???
MinionBaseCooldown = 15;

CurrentPhase = "Wait";
Direction = 1;
Frame = SpawnFrame;

if (global.AILevels[ID] < 21)
{
    MinionCooldown = MinionBaseCooldown;
}
else
{
    MinionCooldown = 0;
}

SpawnedMinion = undefined;

//Create limbs
Arm = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
Head = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
Jaw = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
Torso = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
ArmBack = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);

// Debugging
//dbg_view("MushroomDebug", true);
//dbg_slider(ref_create(self, "Frame"), 0, 1200);

// Get sprite & sounds

// Toppin Monster
SPRITE_Head = skin_sprite(#s("MushroomMonster_Head"), ID, "sprite_01.png");
SPRITE_Jaw = skin_sprite(#s("MushroomMonster_Jaw"), ID, "sprite_02.png");
SPRITE_Torso = skin_sprite(#s("MushroomMonster_Torso"), ID, "sprite_03.png");
SPRITE_Arm = skin_sprite(#s("MushroomMonster_Arm"), ID, "sprite_04.png");
SOUND_Step = skin_sound(sfxMetalFootstep, ID, "sq_step");
SOUND_Blocked = skin_sound(sfxWitheredFreddyBlocked, ID, "sq_blocked");

// Minion
SPRITE_MinionWalker = skin_sprite(#s("MinionWalker"), ID, get_sprite_filenames(5, 9));
SOUND_MinionHit = skin_sound(#sfx("MinionHit"), ID, "sq_minionHit");
SOUND_Alarm = skin_sound(#sfx("Alarm"), ID, "sq_alarm");

// Don't forget to delete sprites in CleanUp

// Assign limb sprites
with (Arm)
{
    DrawDepth = -6;
    sprite_index = other.SPRITE_Arm;
}

with (Jaw)
{
    DrawDepth = -8;
    sprite_index = other.SPRITE_Jaw;
}

with (Torso)
{
    DrawDepth = -9;
    sprite_index = other.SPRITE_Torso;
}

with (Head)
{
    DrawDepth = -7;
    sprite_index = other.SPRITE_Head;
}
