/// IMPORT

instance_destroy(Arm);
instance_destroy(Head);
instance_destroy(Jaw);
instance_destroy(Torso);

sprite_delete(SPRITE_Head);
sprite_delete(SPRITE_Jaw);
sprite_delete(SPRITE_Torso);
sprite_delete(SPRITE_Arm);
sprite_delete(SPRITE_MinionWalker);
skin_sound_delete_array([SOUND_Step, SOUND_Blocked, SOUND_MinionHit, SOUND_Alarm]);

if (SpawnedMinion != undefined)
{
    instance_destroy(SpawnedMinion);
}
