
 /*
    DEATH SCREEN INITIALIZATION

    Sets up the death screen's cursor, music, GUI dimensions,
    fonts, menu options, and button activation functions.

    The player can choose to:
        1. Restart the game.
        2. Return to the main menu.
        3. Exit the game.
 */


// Hide the default Windows cursor.
window_set_cursor(cr_none);


// DEATH MUSIC: Stop other background music and play the death theme.
if (!audio_is_playing(snd_death_music)) {

    // Stop any music left over from previous rooms.
    audio_stop_sound(snd_game_music);
    audio_stop_sound(snd_menu_music);
    audio_stop_sound(snd_new_room_music);
    audio_stop_sound(snd_boss_music);
    audio_stop_sound(snd_small_boss_music);
    audio_stop_sound(snd_next_room_music);

    // Play death music on priority 10 and loop it.
    audio_play_sound(snd_death_music, 10, true);
}


// Set the GUI resolution to match the arena and start screen.
display_set_gui_size(768, 432);


// Restore the custom GUI cursor because the arena hides it.
window_set_cursor(gui_cursor_spr);


// FONT AND HOVER COLOR INITIALIZATION

// Only create the global font if it has not already been initialized.
if (!variable_global_exists("font_medieval")) {
    global.font_medieval = font_add_sprite_ext(gui_font_medieval_spr, " ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789.,!?:;-+'\"()/%&*_", true, 1);
}

// Set the global button hover color if it does not already exist.
if (!variable_global_exists("hover_color")) {
    global.hover_color = c_teal;
}


// MENU INITIALIZATION

// Define the available death screen options.
menu_items = ["Restart", "Main Menu", "Exit Game"];

// -1 means no menu option is currently selected.
selected = -1;

// Set the button appearance and dimensions.
btn_sprite  = gui_dark_button_grey_spr;
btn_w       = 240;
btn_h       = 72;
btn_gap     = 16;

// Position the first button slightly below the vertical center.
btn_start_y = display_get_gui_height() * 0.52;


// Store the mouse's initial GUI position for mouse movement detection.
prev_mx = device_mouse_x_to_gui(0);
prev_my = device_mouse_y_to_gui(0);


// MENU ACTIVATION FUNCTION

// Executes the appropriate action based on the selected menu index.
activate_item = function(_index) {

    switch (_index) {

        // RESTART: Return to the first dungeon room.
        case 0:

            // Stop death music and restart normal game music.
            audio_stop_sound(snd_death_music);

            if (!audio_is_playing(snd_game_music)) {
                audio_play_sound(snd_game_music, 10, true);
            }

            // Make sure the game is no longer paused.
            if (variable_global_exists("gameIsPaused")) {
                global.gameIsPaused = false;
            }

            // Restart the game by returning to the first dungeon room.
            room_goto(outside_dungeon_first_level_room);
            break;


        // MAIN MENU: Return to the start screen.
        case 1:

            // Stop the death music.
            audio_stop_sound(snd_death_music);

            // Clear the pause state before changing rooms.
            if (variable_global_exists("gameIsPaused")) {
                global.gameIsPaused = false;
            }

            // Restore the standard GUI resolution.
            display_set_gui_size(768, 432);

            // Return to the main menu.
            room_goto(start_room);
            break;


        // EXIT: Close the game.
        case 2:

            game_end();
            break;
    }
}
