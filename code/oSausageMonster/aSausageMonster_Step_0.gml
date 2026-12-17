/// IMPORT

AI = global.AILevels[ID];
IsRunning = DoneKnocks < ScheduledKnocks; // Keeps running while knock quota not reached

// Wait phase : Minion Spawn is in cooldown
if (CurrentPhase == "Wait" && AI > 0)
{
    MinionCooldown = max(MinionCooldown - 0.016666666666666666, 0);
    
    if (global.CamUp)
    {
        CurrentPhase = "WaitForCamDown";
    }
}

// WaitForCamDown phase : Will try to spawn minion next time the cams are flipped down
if (CurrentPhase == "WaitForCamDown")
{
    // This is mostly based on Toy Chica's cupcake spawn logic

    MinionCooldown = max(MinionCooldown - 0.016666666666666666, 0);
    
    if (!global.CamUp)
    {
        if (!instance_exists(#o("MushroomMinion")) && irandom_range(1, 20) <= AI && MinionCooldown == 0)
        {
            SpawnedMinion = instance_create_layer(0, 0, "InFrontOf_Wall", #o("MushroomMinion"));
            MinionCooldown = (AI < 21) ? MinionBaseCooldown : 0; // Guaranteed spawn on level SP
            CurrentPhase = "MinionInOffice";
            
            with (SpawnedMinion)
            {
                Owner = other;
                OwnerAI = other.AI;
                Direction = (irandom(1) == 1) ? 1 : -1; // Randomize walk direction
                sprite_index = other.SPRITE_MinionWalker;
            }
        }
        else
        {
            CurrentPhase = "Wait";
        }
    }
}

// MinionInOffice Phase : Waiting for minion to trigger the alarm
if (CurrentPhase == "MinionInOffice")
{
    if (SpawnedMinion.Mode == "AlarmOn")
    {
        CurrentPhase = "AlarmOn";
        Frame = SpawnFrame;
        DoneKnocks = 0;
        AlarmDelay = BaseAlarmDelay;

        // 3 knocks
        // Multiplied by 1 + (Amount of times the alarm was triggered * 0.25 to 0.75 depending on AI)
        ScheduledKnocks = floor(3 * (1 + (AlarmTriggeredAmount * lerp(0.25, 0.75, AI / 20))));

        AlarmTriggeredAmount++;
    }
}

// AlarmOn Phase :  Running between doors, mostly based of Withered Freddy
if (CurrentPhase == "AlarmOn")
{
    if (Frame >= EndFrame) // Reached doorway ?
    {
        var Autoblock = !doorway_available(Direction); // For stuff like Glamrock Freddy, Big Top, etc...

        if (global.Doors[sign_to_binary(Direction)] || Autoblock) // Is door closed ?
        {
            if (DoorTimer >= 5) // Has door been closed long enough ?
            {
                if (!Autoblock)
                {
                    simple_sound(sfxBlock, Frame * Direction, -20, false);
                    reverb_sound(SOUND_Blocked, Frame * Direction, -20);
                }
                
                
                if (IsTired) // Stop running if it was the last knock
                {
                    AlarmOn = false;
                }
                
                Direction *= -1; // Flip direction

                // Reset timers
                Delay = Autoblock ? BaseDoorDelay / 2 : BaseDoorDelay;
                KillTimer = 0;
                DoorTimer = 0;
                StepTimer = 40;
                
                if (!instance_exists(oLaserDoor))
                {
                    DoneKnocks++; // Increment knocks
                }
                else
                {
                    DoneKnocks = ScheduledKnocks; // Immediatly stop running if laser doors
                }
                
                if (!Autoblock)
                {
                    block_tokens();
                }
                
                if (DoneKnocks >= ScheduledKnocks) // Is knock quota reached ?
                {
                    Frame = SpawnFrame;
                    Delay = 0;
                    DoneKnocks = 0;
                    ScheduledKnocks = 0;
                    CurrentPhase = "Wait";
                    
                    if (instance_exists(SpawnedMinion))
                    {
                        SpawnedMinion.Mode = "Despawn"; // Despawn minion if any
                    }
                }
                else
                {
                    Frame = StartFrame; // Reset running progress otherwise
                }
            }
            else
            {
                DoorTimer++;
            }
        }
        else if ((!IsTired && KillTimer > NormalKillTime) || (IsTired && KillTimer > TiredKillTime)) // Jumpscare if at the doorway long enough and the door is open
        {                                                                                            // Takes a bit longer if tired
            jumpscare(ID, Direction, 0, true);
        }
        
        if (!Autoblock)
        {
            KillTimer++;
        }
    }
    else if (Delay > 0) // Delay after knocking at a door
    {
        Delay--;
    }
    else if (AlarmDelay > 0) // Delay after alarm before she actually starts running
    {
        AlarmDelay--;
    }

    // This last part only runs if not at the doorway & both delays aren't active

    else if (AI > 0 && DoneKnocks < ScheduledKnocks) 
    {
        var Walkspeed;
        
        if (DoneKnocks < (ScheduledKnocks - 1))
        {
            if (EnableSpeedUp) // Old mechanic where she would speedup each knock. EnableSpeedUp is always false
            {
                Walkspeed = lerp(9, 13, DoneKnocks / (ScheduledKnocks - 1)); // Unused
            }
            else
            {
                Walkspeed = 13; // This is the used one
            }
            
            IsTired = false;
        }
        else // Becomes tired if it's the last knock before quota
        {
            Walkspeed = 8;
            IsTired = true;
        }
        
        Frame += Walkspeed;

        // Part that makes footstep sounds

        StepTimer -= Walkspeed;
        
        if (StepTimer <= 0) 
        {
            simple_sound(SOUND_Step, Frame * Direction * 3, -200, false, 0.3, 0, 1.05);
            StepTimer += 180;
        }
    }
}
