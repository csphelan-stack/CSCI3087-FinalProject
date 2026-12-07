// Only run the end-of-wave logic once all waves have been completed.
if (global.waves_complete) {

    var _cam = view_camera[0];

    // Apply random camera movement while the screen shake timer is active.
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

    // Count down the timer while it is active.
    if (timer > 0) {
        timer--;
    }

    // Return to the starting room when the timer expires or the player presses R.
    if (timer <= 0 || keyboard_check_pressed(ord("R"))) {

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