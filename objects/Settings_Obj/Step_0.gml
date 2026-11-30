//to add onto this we need a variable to indicate when we can pause the game
// and when we cant if we dont want the user to be able to pause whenever they want.

// Esc was pressed: what it does depends on where you are in the menu
if(keyboard_check_pressed(global.pauseGameBtn)){
	if (waiting_for_key != -1) waiting_for_key = -1;		// Esc cancels picking a new key
	else if (menu_page != "main") open_page("main");		// Esc backs out of Settings / Options
	else {
		global.gameIsPaused= !global.gameIsPaused;   // on the main page (or not paused): pause or unpause
		if (global.gameIsPaused) layout_menu();		// centre the menu on the screen (see Create)
	}
}
else if (global.gameIsPaused) {   // paused, and Esc wasn't pressed this step
	pause_menu_step();   // clicks and key presses on the Settings / Options pages (draw_buttons_settings_script)
}


// while paused: set the cursor and keep a picture of the room for behind the menu
if(global.gameIsPaused){

	window_set_cursor(gui_cursor_spr);   // note: window_set_cursor expects a cr_ cursor constant, not a sprite (the cursor sprite is drawn in Draw GUI End)


	  if (!surface_exists(pause_surface)) { pause_surface = surface_create(room_width, room_height); }   // make the surface the size of the room, if it doesn't exist yet
	// Draw the room to the surface
	surface_set_target(pause_surface);   // draw onto the surface instead of the screen
	draw_clear_alpha(c_aqua, 0);   // start it fully see-through
	draw_self(); // or draw the room manually if needed
	surface_reset_target();   // back to drawing on the screen





}
else{   // not paused
	global.gameIsPaused = false;   // make sure it stays false
	menu_page = "main";		// next pause always opens on the main buttons
	waiting_for_key = -1;   // not waiting for a key

// free the room picture's memory, since it's only needed while paused
if (surface_exists(pause_surface)) {
	surface_free(pause_surface);
}
pause_surface = -1;   // -1 = no surface
}