// Settings_Obj: the pause menu. one is placed in every game room. Esc pauses and unpauses (Step), Draw GUI draws the menu,
// and draw_buttons_settings_script makes the buttons and handles the Settings (controls) and Options pages
global.gameIsPaused = false;   // not paused when a room starts. true freezes the game: everything that moves checks this
global.pauseGameBtn = vk_escape;   // the key that pauses and unpauses
global.hover_color = c_teal;	// colour of anything the mouse is over in the pause menu (and the control waiting for a key)

pause_surface=-1;   // a surface for a picture of the room behind the menu (-1 = none made yet)

//lower depth draws on top in Draw GUI: -150 puts the menu above the upgrade cards (-100/-101)
//but still under its own buttons (-200)
depth = -150;

// the 4 main-page buttons: the text on each, the button object, and its sprite
settingsA = array_create(4);   // an empty list with room for 4

btn_num = array_length(settingsA);   // how many buttons there are (4)


settingsA[0] = {label:"Resume",obj: resume_btn_obj ,spr: gui_dark_button_blue_spr};   // Resume: closes the menu
settingsA[1] = {label:"Settings",obj: settings_btn_obj ,spr: gui_dark_button_black_spr};   // Settings: opens the controls page
settingsA[2] = {label:"Options",obj: options_btn_obj ,spr: gui_dark_button_grey_spr};   // Options: opens the options page (empty for now)
settingsA[3] = {label:"Exit",obj: exit_btn_obj ,spr: gui_dark_close_spr}; // exit stays the last entry, it goes in the corner with no text


// the gold frame behind the menu, and its size in GUI pixels
width_settings_background = 615;   // frame width
height_settings_background = 425;   // frame height

background_spr= gui_dark_frame_gold_spr;   // the frame's sprite


// button layout, everything is placed relative to the background frame above
btn_size = 140;			// every menu button is drawn as a 140x140 square so they all match
btn_gap = 40;			// space between the buttons in the row

close_w = 42;			// the exit X (sprite is 35x40)
close_h = 48;   // the X's clickable height
close_inset_x = 72;		// keeps the X off the gold swirls in the top-right corner
close_inset_y = 36;   // how far down from the frame's top the X sits

label_scale = 2;		// size of the text drawn on the buttons, keep it a whole number so the pixel font stays crisp


// pause menu pages: "main" (the three buttons), "settings" (change controls) or "options"
menu_page = "main";
waiting_for_key = -1;	// which control is waiting for a new key on the Settings page, -1 = none
input_delay = 0;		// skips clicks for a couple of steps after switching page

// switches the menu to another page: "main", "settings" or "options"
open_page = function(_page){
	menu_page = _page;   // the page to show
	waiting_for_key = -1;   // stop waiting for a key, if it was
	input_delay = 2;   // ignore clicks for 2 steps, so the click that opened the page doesn't also click something on it
};

// Settings page rows: Forward/Backward/Left/Right in the left column, Attack/Dash/Parry in the right
controls = controls_list();   // the 8 controls that can be changed (controls_list in draw_buttons_settings_script)
ctrl_row_w = 240;		// a row is the control's name on the left and its key box on the right
ctrl_row_h = 34;   // each row's height
ctrl_row_gap = 10;   // the gap between rows
ctrl_box_w = 104;   // the width of the key box on the right of each row

// Back button in the bottom right of the frame, hint text in the bottom left
back_w = 112;   // the Back button's width
back_h = 44;   // and height


// where everything goes on screen. the frame is centred on the GUI, so it doesn't matter where
// this object is placed in the room. runs here, and again every time the game pauses
// (in case the GUI size gets set after this object is made)
layout_menu = function(){
	startx_b = floor((display_get_gui_width()  - width_settings_background)  / 2);   // the frame's left edge, so it's centred across the screen
	starty_b = floor((display_get_gui_height() - height_settings_background) / 2);   // its top edge, centred down the screen

	page_title_x = startx_b + 72;	// page titles go in the top left, just past the gold corner swirls
	page_title_y = starty_b + 54;   // the page titles' y

	ctrl_col_x = [startx_b + 60, startx_b + 330];   // the x of the left (movement) and right (actions) columns
	ctrl_header_y = starty_b + 108;   // the y of the column headings
	ctrl_rows = [];   // each control row's position, worked out below
	for (var i = 0; i < array_length(controls); i++) {   // for each control
		var col = (i < 4) ? 0 : 1;   // the first 4 go in the left column, the rest in the right
		var row = (i < 4) ? i : i - 4;   // its row within that column
		ctrl_rows[i] = {x: ctrl_col_x[col], y: starty_b + 130 + row * (ctrl_row_h + ctrl_row_gap)};   // below the headings, one row height + gap apart
	}

	back_x = startx_b + width_settings_background - 72 - back_w;   // the Back button's left edge: inside the frame's bottom-right corner
	back_y = starty_b + height_settings_background - 92;   // its top edge
	hint_x = startx_b + 72;   // the hint text starts at the left of the frame
	hint_y = back_y + back_h / 2;   // level with the middle of the Back button
};
layout_menu();   // work out the positions now (Step does it again each time the game pauses)
