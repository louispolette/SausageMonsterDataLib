/// IMPORT

AI = global.AILevels[ID];

if (Phase == "Reset")
{
    StepsDone = 0;
    EnterProgress = 0;
    ArmRaiseFactor = 0;
    SpriteIndex = 1;
    Frame = 0;
    DoorClosedFrames = 0;
    DoorOpenFrames = 0;
    ScaleFactor = 0.6;
    Head.image_alpha = 0;
    HeadChopped.image_alpha = 0;
    Phase = "Inactive";
    
    if (AI < 21)
    {
        SpawnTimer = round((820 / (AI + 10)) * random_range(0.75, 1.25));
    }
    else
    {
        SpawnTimer = round((480 / (AI + 10)) * random_range(0.75, 1.25));
    }
}

if (Phase == "Inactive")
{
    if (SpawnTimer <= 0 && doorway_available(1))
    {
        StepsDone = 0;
        Phase = "Walking";
        occupy_doorway(ID, 1);
    }
    
    if (AI > 0)
    {
        SpawnTimer -= 0.016666666666666666;
    }
}

var StepInterval = BaseStepInterval - lerp(0, 35, AI / 20);
var TotalSteps = BaseTotalSteps;

if (AI >= 21)
{
    StepInterval = 20;
    TotalSteps = ceil(BaseTotalSteps * 1.25);
}

if (Phase == "Walking")
{
    if (Frame >= StepInterval)
    {
        if (StepsDone >= (TotalSteps - 1))
        {
            Phase = "Peeking In";
            StingerSound = simple_sound(SOUND_Stinger, 600, 0, false, 2);
        }
        
        var StepClip = ((StepsDone % 2) == 0) ? SOUND_Step1 : SOUND_Step2;
        var StepSound = reverb_sound(StepClip, 1500, 0);
        audio_sound_gain(StepSound, lerp(0, 1, (StepsDone + 1) / TotalSteps), 0);
        StepsDone++;
        Frame = 0;
    }
}

if (Phase == "Peeking In")
{
    EnterProgress = Frame / StepInterval;
    
    if (Frame >= (StepInterval * 0.5))
    {
        SpriteIndex = 0;
    }
    
    if (Frame >= StepInterval)
    {
        if (StingerSound != undefined && audio_is_playing(StingerSound))
        {
            audio_stop_sound(StingerSound);
        }
        
        EnterProgress = 1;
        Frame = 0;
        var StepClip = ((StepsDone % 2) == 0) ? SOUND_Step1 : SOUND_Step2; // Redundant, I know
        reverb_sound(StepClip, 1250, 0, false, 2, 0);
        reverb_sound(SOUND_Knife, 1500, 0, false, 2, 0.5);
        DoorHasBeenOpenSinceAttackStart = false;
        Phase = "Attack";
    }
}

if (Phase == "Attack")
{
    if (!global.Doors[1])
    {
        DoorHasBeenOpenSinceAttackStart = true;
        DoorOpenFrames++;       // Count time spent with door Open (leads to jumpscare)
    }
    else
    {
        DoorClosedFrames++;     // Count time spent with door Closed (leads to door hit)
    }
    
    var KillTime = lerp(KillTimeMax, KillTimeMin, AI / 20);
    
    if ((global.Doors[1] && DoorHasBeenOpenSinceAttackStart) || instance_exists(oLaserDoor))
    {
        HeadYVel = -12.5;
        HeadXVel = 3;
        HeadChoppedAngularVel = 5;

        Head.image_alpha = 0;
        HeadChopped.image_alpha = 1;

        reverb_sound(SOUND_HeadChoppedGore, 300, 0, false, 5, 0.75, 0.15);

        var ChosenVoiceclipIndex = irandom(array_length(SOUND_HeadChoppedVoice) - 1)
        reverb_sound(SOUND_HeadChoppedVoice[ChosenVoiceclipIndex], 300, 0, false, 1);

        block_tokens();
        clear_doorway(ID, 1); // Set to "Side" when both sides implemented

        Phase = "HeadChoppedDelay";
        Frame = 0;
    }
    else if (DoorOpenFrames >= KillTime || DoorClosedFrames >= KnockDoorTime)
    {
        if (global.Doors[1])
        {
            if (!instance_exists(oLaserDoor))
            {
                drain_power(PowerDrain)
                PowerDrain = min(PowerDrain + 1, 5);
                simple_sound(sfxPowerOn, 2000, 0, false, 100);
            }
            
            reverb_sound(sfxWitheredFreddyBlocked, 1500, 0, false, 10, 0.25, 0.05);
            block_tokens();
            clear_doorway(ID, 1); // Set to "Side" when both sides implemented

            EnterProgress = 0;
            Phase = "Reset";
        }
        else
        {
            Phase = "Kill";
        }
        
        Frame = 0;
        DoorClosedFrames = 0;
        DoorOpenFrames = 0;
    }
}

if (Phase == "HeadChoppedDelay")
{
    if (Frame >= 5)
    {
        Head.image_angle = 0;
        Phase = "HeadChopped";
    }
}

if (Phase == "HeadChopped")
{
    if (HeadYVel < 0)
    {
        HeadYVel += 0.75;
    }
    else
    {
        HeadYVel += 1;
    }
    
    var AnimDuration = 80;
    EnterProgress = 1 - ((Frame * 2.5) / AnimDuration);
    
    if (Frame >= (AnimDuration * 0.5))
    {
        SpriteIndex = 1;
    }
    
    if (Frame >= AnimDuration)
    {
        HeadChopped.image_alpha = 0;
        HeadPeekGrowFactor = 0;
        Phase = "Reset";
    }
}

if (Phase == "Kill")
{
    jumpscare(ID, 1, 0, true);
}

Frame++;

// ----------------------------------------- GRAPHICS -------------------------------------------

var WalkBobbingFactor = 0;

if (Phase == "Peeking In")
{
    WalkBobbingFactor = abs(sin(pi * (Frame / StepInterval)));
}

if (Phase == "Attack")
{
    ArmRaiseFactor = lerp(ArmRaiseFactor, 1, 0.275);
    HeadPeekGrowFactor = lerp(HeadPeekGrowFactor, 1, 0.275);
}

var BodyX = 1856;
var BodyY = 720 - (WalkBobbingFactor * WalkBobbingAmplitude);

var HeadX = BodyX;
var HeadY = BodyY - (((-10 * HeadPeekGrowFactor) + 70) * ScaleFactor);

var TargetHeadAngle = 0;

if (Phase == "Attack")
{
    TargetHeadAngle = 20;
}

HeadTurnAngularVel = lerp(HeadTurnAngularVel, (TargetHeadAngle - HeadAngleOffset) * 0.75, 0.2);
HeadAngleOffset += HeadTurnAngularVel;

var HeadA = HeadAngleOffset;

var ArmX = BodyX + (67 * ScaleFactor);
var ArmY = BodyY + ((-34 - (ArmRaiseAmount * ArmRaiseFactor)) * ScaleFactor);
var ArmA = 0;

var BodyAlpha = EnterProgress / 0.8;
var HeadAlpha = EnterProgress / 0.8;
var ArmAlpha = EnterProgress / 0.8;

if (Phase == "HeadChopped")
{
    HeadX = Head.x + HeadXVel;
    HeadY = Head.y + HeadYVel;
    HeadA = Head.image_angle + HeadChoppedAngularVel;
    HeadAlpha = 0;
}

if (Phase == "Peeking In" || Phase == "Attack")
{
    ScaleFactor = lerp(ScaleFactor, 1, 0.1);
}

// Applying everything to the bodyparts :

// BODY
with (Body)
{
    x = BodyX;
    y = BodyY;

    image_alpha = BodyAlpha;

    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;

    image_index = other.SpriteIndex;
}

// HEAD (NOT CHOPPED)
with (Head)
{
    x = HeadX;
    y = HeadY;

    image_angle = HeadA;

    image_alpha = HeadAlpha;

    image_xscale = other.ScaleFactor + (0.15 * other.HeadPeekGrowFactor);
    image_yscale = other.ScaleFactor + (0.15 * other.HeadPeekGrowFactor);

    image_index = other.SpriteIndex + ((other.Phase == "Attack") * 2);
}

// HEAD (CHOPPED)
with (HeadChopped)
{
    x = HeadX - 35;
    y = HeadY - 10;

    image_xscale = other.ScaleFactor * 0.9;
    image_yscale = other.ScaleFactor * 0.9;

    image_angle = HeadA - 90;
}

// ARM
with (Arm)
{
    x = ArmX;
    y = ArmY;

    image_angle = ArmA;

    image_alpha = ArmAlpha;

    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;

    image_index = other.SpriteIndex;
}
