// Begin Step: while the end cutscene plays the player is hidden behind it, so he can't move.
// (done here, before his own Step, because the pause menu script turns can_move back on every frame)
if (cutscene_started && instance_exists(main_character_Obj)) {
    main_character_Obj.can_move = false;
}
