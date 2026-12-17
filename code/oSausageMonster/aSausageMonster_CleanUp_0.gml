/// IMPORT

// Destroy bodyparts
instance_destroy(Head);
instance_destroy(HeadChopped);
instance_destroy(Body);
instance_destroy(Arm);

// Sprite Cleanup
sprite_delete(SPRITE_Head);
sprite_delete(SPRITE_HeadChopped);
sprite_delete(SPRITE_Body);
sprite_delete(SPRITE_Arm);

// Sound cleanup
skin_sound_delete_array(SOUND_HeadChoppedVoice);
skin_sound_delete_array([SOUND_Step1, SOUND_Step2, SOUND_Stinger, SOUND_Knife, SOUND_HeadChoppedGore]);

// Clear door
clear_doorway(ID, 1);

// Clear looping sounds
if (StingerSound != undefined && audio_is_playing(StingerSound))
{
    audio_stop_sound(StingerSound);
}
