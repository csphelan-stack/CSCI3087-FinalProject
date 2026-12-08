// Only run the end-of-wave logic once all waves have been completed.
if (global.waves_complete) {

    // ---------- the moment the last wave is beaten: start the end cutscene ----------
    if (!cutscene_started) {
        cutscene_started = true;
        cut_t = 0;

        // hides the player's HUD (see main_character_Obj Draw GUI)
        global.end_cutscene_on = true;

        // the player can't fight during the cutscene
        with (main_character_Obj) {
            can_attack  = false;
            can_dash    = false;
            can_parry   = false;
            can_special = false;
        }
    }

    // Everything below stops while the game is paused (Esc still opens the pause menu).
    if (global.gameIsPaused) {
        exit;
    }

    var _cam = view_camera[0];

    // Apply random camera movement while the screen shake timer is active.
    // (the cutscene now covers the room, so this can't be seen)
    if (shake_time > 0) {
        // Get the camera's current position.
        var _x = camera_get_view_x(_cam);
        var _y = camera_get_view_y(_cam);

        // Generate random horizontal and vertical offsets based on the shake magnitude.
        var _offset_x = random_range(-shake_mag, shake_mag);
        var _offset_y = random_range(-shake_mag, shake_mag);

        // Shift the camera by the random offsets and decrease the shake timer.
        camera_set_view_pos(_cam, _x + _offset_x, _y + _offset_y);
        shake_time--;
    }

    // ---------- move the cutscene along ----------
    cut_t++;

    // the words appear once every picture has had its turn
    var _frame_steps = max(1, round(frame_time * game_get_speed(gamespeed_fps)));
    if (!text_shown && cut_t >= cutscene_frames * _frame_steps) {
        text_shown = true;
    }

    // nothing else happens until the words are on screen
    if (!text_shown) {
        exit;
    }

    // Gradually increase the text size until it reaches the maximum value of 4.
    // This creates a simple growing animation for the victory message.
    if (size < 4) {
        size += 0.01;
    }

    // Count down the timer while it is active.
    if (timer > 0) {
        timer--;
    }

    // Return to the starting room when the timer expires or the player presses R.
    if (timer <= 0 || keyboard_check_pressed(ord("R"))) {

        // the cutscene is over: the HUD can show again
        global.end_cutscene_on = false;

        // Restore the GUI to the game's base resolution.
        display_set_gui_size(768, 432);

        // Remove the room controller before leaving the current room.
        if (instance_exists(Room_controller_object)) {
            instance_destroy(Room_controller_object);
        }

        // Remove the current character instance.
        if (instance_exists(main_character_Obj)) {
            instance_destroy(main_character_Obj);
        }

        // Return to the starting room.
        room_goto(start_room);
    }
}
