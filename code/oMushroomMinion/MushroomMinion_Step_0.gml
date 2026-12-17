/// IMPORT

if (!instance_exists(#o("MushroomMonster"))) // Destroy if Mushroom Monster is gone
{
    instance_destroy();
    exit;
}

AI = OwnerAI;

// Kill if clicked on while monitor down and alarm isn't on
if (!global.CamUp && place_meeting(x, y, o3DMouse) && mouse_check_button_pressed(mb_left) && (Mode == "Walking" || Mode == "Transition"))
{
    audio_play_sound(Owner.SOUND_MinionHit, 15, false, 2);
    
    if (OwnerAI < 21) // Minion is guaranteed to spawn and with no cooldown on SP diff, so no farming !
    {
        block_tokens(); 
    }
    
    Mode = "Hit";
    Owner.CurrentPhase = "Wait";

    image_alpha = 2;
    image_index = 4;

    HitX = x;
    HitY = y;

    HitXVel = 1.5 * -Direction;
    HitYVel = -20;

    TransitionFrame = 0;
}

// Death animation
if (Mode == "Hit")
{
    if (HitFrame >= 90) // Destroy after 1.5 seconds (should be offscreen by that time)
    {
        instance_destroy(self);
        exit;
    }
    else
    {
        HitFrame++;
        HitYVel = (HitYVel <= 0) ? (HitYVel + 0.9) : (HitYVel + 2);
        x += HitXVel;
        y += HitYVel;
    }
}
// Walking towards other side of the office
else if (Mode == "Walking")
{
    var ProgressMult = global.CamUp ? 1.5 : 1; // Walks faster if cams up
    
    // Add progress
    if (AI < 21)
    {
        Frame += (ProgressMult * lerp(1.5, 2.1, AI / 20));
    }
    else
    {
        Frame += (ProgressMult * 2.35); // Extra fast on SP
    }
    
    if (Frame >= DestinationFrame) // Destination reached
    {
        y = BaseY;
        Mode = "Transition";
        TransitionFrame = 0;
        image_index = 1;
    }
    else // Walk animation
    {
        x = lerp(BaseX - ((TravelLength / 2) * Direction), BaseX + ((TravelLength / 2) * Direction), Frame / DestinationFrame);

        var BobFrequency = 5;
        var BobAmplitude = 5;

        y = BaseY - abs(dsin(Frame * BobFrequency) * BobAmplitude);

        image_xscale = -Direction * ScaleFactor;
    }
}
// Short transition animation before alarm (can still be killed at this point)
else if (Mode == "Transition")
{
    TransitionFrame++;
    
    if (TransitionFrame >= 15) // Animation done
    {
        AlarmSound = audio_play_sound(Owner.SOUND_Alarm, 15, false, 0.5);
        Mode = "AlarmOn";

        AlarmFrame = 0;
        BounceFrame = 0;
        BreathFrame = 0;

        image_index = 3;
    }
    else if (TransitionFrame >= 7)
    {
        image_index = 2;
    }
    else
    {
        image_index = 1;
    }
}
// Alarm is on
else if (Mode == "AlarmOn")
{
    if (BounceFrame < 8) // Bounce anim at start of alarm
    {
        BounceFrame++;
        image_xscale = lerp(0.75, 1, BounceFrame / 8) * ScaleFactor;
        image_yscale = lerp(1.25, 1, BounceFrame / 8) * ScaleFactor;
    }
    else // Breathing idle anim
    {
        BreathFrame++;
        var BreathValue = dsin(BreathFrame * 4) * 0.05;
        image_xscale = ScaleFactor * (1 + BreathValue);
        image_yscale = ScaleFactor * (1 - BreathValue);
    }
    
    if (!audio_is_playing(AlarmSound) || AlarmFrame > 1000) // Go away once the sound is done playing (or alarm is playing for too long, in case skin adds a very long sound)
    {
        Mode = "Despawn";

        BounceFrame = 0;
        AlarmFrame = 0;

        image_index = 1;
    }
    else
    {
        AlarmFrame++;
    }
}
else if (Mode == "Despawn")
{
    if (BounceFrame < 8) // Bouncing anim again but reversed
    {
        BounceFrame++;
        image_xscale = lerp(1.25, 1, BounceFrame / 8) * ScaleFactor;
        image_yscale = lerp(0.75, 1, BounceFrame / 8) * ScaleFactor;
    }
    
    // Fall
    DespawnFrame++;
    DespawnVel += 0.15;
    y += DespawnVel;
    
    if (audio_is_playing(AlarmSound))
    {
        audio_stop_sound(AlarmSound);
    }
    
    if (DespawnFrame >= 90) // Despawn after 1.5 seconds
    {
        instance_destroy(self);
    }
}
