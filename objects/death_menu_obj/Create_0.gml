// cursor object for death room
window_set_cursor(cr_none);


if (!audio_is_playing(snd_death_music)) {
    audio_stop_sound(snd_game_music);
    audio_stop_sound(snd_menu_music);
    audio_stop_sound(snd_new_room_music);
    audio_stop_sound(snd_boss_music);
    audio_stop_sound(snd_small_boss_music);
    audio_stop_sound(snd_next_room_music);
    audio_play_sound(snd_death_music, 10, true);
}

// GUI size matches the arena and start screen
display_set_gui_size(768, 432);

// The arena hides the system cursor, so show it again here
window_set_cursor(gui_cursor_spr);

// Same font and hover color guards as the start menu
if (!variable_global_exists("font_medieval")) {
    global.font_medieval = font_add_sprite_ext(gui_font_medieval_spr, " ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789.,!?:;-+'\"()/%&*_", true, 1);
}
if (!variable_global_exists("hover_color")) {
    global.hover_color = c_teal;
}

menu_items = ["Restart", "Main Menu", "Exit Game"];
selected   = -1;

btn_sprite  = gui_dark_button_grey_spr;
btn_w       = 240;
btn_h       = 72;
btn_gap     = 16;
btn_start_y = display_get_gui_height() * 0.52;

prev_mx = device_mouse_x_to_gui(0);
prev_my = device_mouse_y_to_gui(0);

activate_item = function(_index) {
    switch (_index) {
       case 0: // Restart
    audio_stop_sound(snd_death_music);
    if (!audio_is_playing(snd_game_music)) {
        audio_play_sound(snd_game_music, 10, true);
    }
    if (variable_global_exists("gameIsPaused")) global.gameIsPaused = false;
    room_goto(outside_dungeon_first_level_room);
    break;
case 1: // Main Menu
    audio_stop_sound(snd_death_music);
    if (variable_global_exists("gameIsPaused")) global.gameIsPaused = false;
	display_set_gui_size(768, 432);
    room_goto(start_room);
    break;

     case 2: // Exit
            game_end();
            break;
    }
}