// draw_buttons_settings_script: draw_buttons_settings() runs on Settings_Obj every frame (from its Draw GUI).
// Paused: freezes every other instance's speed and alarms and creates / places the pause menu buttons.
// Unpaused: removes the buttons. No arguments. The rest of this script is the shared menu text functions,
// the controls list (rebinding, saving and loading keys) and the Settings / Options pages.
function draw_buttons_settings(){

// NOT paused: hide the cursor, let the player move, and remove the pause buttons
if(!global.gameIsPaused){   // the game is running

	window_set_cursor(cr_none);   // hide the mouse cursor during play

	main_character_Obj.can_move=true;   // note: this runs every frame, so it overrides anything else (dialogue, cutscenes) that sets can_move to false

	for(var r =0; r< btn_num; r++){   // for each pause button

		var inst = instance_destroy(settingsA[r].obj);   // remove it (instance_destroy doesn't return anything, so inst is unused)

	}



}
else{   // the game IS paused


	// freeze everything else's built-in movement and alarms while paused.
	// note: this runs every frame while paused, so after the first frame it saves the already-zeroed values,
	// and the restore branch below can't run because it's inside this paused branch
	if (global.gameIsPaused)
	{

		with (all)   // every instance in the room runs this block
		{
			if (object_index == Settings_Obj) continue;   // except the pause menu itself

			// Save and stop built-in movement
			p_hspd  = hspeed;
			p_vspd  = vspeed;
			p_grav  = gravity;
			p_path  = path_speed;
			hspeed = 0; vspeed = 0; gravity = 0; path_speed = 0;   // then stop them

			// Save and freeze alarms
			for (var i = 0; i < 12; i++)   // GameMaker objects have 12 alarms (0-11)
			{
				p_alarm[i] = alarm[i];   // remember the alarm's countdown
				alarm[i] = -1;   // -1 = alarm off
			}
		}
	}
	else
	{
		// put every instance's movement and alarms back
		with (all)
		{
			if (object_index == Settings_Obj) continue;   // except the pause menu

			hspeed = p_hspd;   // the horizontal speed saved when the game paused
			vspeed = p_vspd;   // vertical speed
			gravity = p_grav;   // gravity
			path_speed = p_path;   // speed along a path

			for (var i = 0; i < 12; i++) alarm[i] = p_alarm[i];   // and the 12 alarms
		}
	}


	// the Settings / Options pages draw their own stuff, so the main buttons go away while one is open
	if (menu_page != "main") {
		for (var r = 0; r < btn_num; r++) instance_destroy(settingsA[r].obj);
		return;
	}

	// the normal buttons sit in one row centered in the frame, the exit X goes in the top-right corner
	var row_count = btn_num - 1;
	var row_w = row_count * btn_size + (row_count - 1) * btn_gap;
	var row_x = startx_b + (width_settings_background - row_w) / 2;
	var row_y = starty_b + (height_settings_background - btn_size) / 2 + 16;

	for(var r =0; r< btn_num; r++){   // for each button

		var obj = settingsA[r].obj;   // which button object this is

		// only make each button once, this runs every frame while paused
		var inst = instance_exists(obj) ? instance_find(obj, 0) : instance_create_depth(0,0,-200,obj);

		// give the button its look and text from settingsA
		inst.sprite_index = settingsA[r].spr;   // its sprite
		inst.label = settingsA[r].label;   // its text
		inst.label_scale = label_scale;   // how big its text is

		if (obj == exit_btn_obj) {   // the exit X: small, in the top-right corner
			inst.button_w = close_w;   // its size
			inst.button_h = close_h;   // (height)
			inst.gui_x = startx_b + width_settings_background - close_inset_x - close_w;   // x: inside the frame's right edge
			inst.gui_y = starty_b + close_inset_y +20;   // y: near the frame's top
		}
		else {   // the other buttons: big squares in the row
			inst.button_w = btn_size;   // square button size
			inst.button_h = btn_size;   // (height)
			inst.gui_x = row_x + r * (btn_size + btn_gap);   // x: each one a button + a gap further right
			inst.gui_y = row_y;   // all at the row's y
		}

	}


}





}


// draws a button's text centered on top of it, with a dark shadow so it reads on any button colour
function draw_button_label(_x, _y, _w, _h, _text, _col, _scale){
	draw_menu_text(_x + _w / 2, _y + _h / 2, _text, _col, _scale, fa_center);   // the centre of the button, using the shared text function below
}


// _wrap_w (optional): wrap the text into lines no wider than this many GUI pixels.
// leave it out (or -1) for one line, like before
function draw_menu_text(_x, _y, _text, _col, _scale, _halign, _wrap_w = -1){

	_y += _scale;	// nudge down a font pixel, the font's height includes room for g/p/y tails

	var old_font = draw_get_font();   // remember the current font so it can be put back
	draw_set_font(global.font_medieval);   // the pixel medieval font

	draw_set_halign(_halign);   // left, centre or right aligned

	if (_wrap_w > 0) {   // a width was given: wrap the text into a paragraph
		// paragraph: draws DOWN from _y, so extra lines don't grow up over whatever is above it
		draw_set_valign(fa_top);   // lines go down from _y

		var _w   = _wrap_w / _scale;         // the wrap width is measured before scaling
		var _sep = string_height("M") + 2;   // line spacing: one font line plus a 2 px gap

		draw_set_colour(c_black);   // the shadow first, in black
		draw_text_ext_transformed(_x + _scale, _y + _scale, _text, _sep, _w, _scale, _scale, 0);	// shadow
		draw_set_colour(_col);   // then the real text in its colour
		draw_text_ext_transformed(_x, _y, _text, _sep, _w, _scale, _scale, 0);   // on top of the shadow
	}
	else {
		// one line, centred on _y (same as before)
		draw_set_valign(fa_middle);   // centred up and down on _y

		draw_set_colour(c_black);   // black shadow
		draw_text_transformed(_x + _scale, _y + _scale, _text, _scale, _scale, 0);	// shadow, one font pixel down-right
		draw_set_colour(_col);   // the text's colour
		draw_text_transformed(_x, _y, _text, _scale, _scale, 0);   // the text itself
	}

	// put the drawing settings back the way other code expects them
	draw_set_font(old_font);   // the font that was set before
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_colour(c_white);
}


// how wide _text is in the medieval font at scale 1
function menu_text_width(_text){
	var old_font = draw_get_font();   // remember the current font
	draw_set_font(global.font_medieval);   // measure in the medieval font
	var w = string_width(_text);   // its width at scale 1
	draw_set_font(old_font);   // put the font back
	return w;   // hand back the width
}



// ---------------- controls ----------------

// every control the Settings page can change: the label it shows, and the global variable that holds the key
function controls_list(){
	return [   // label = the name shown on the Settings page, name = the global variable holding the key
		{label:"Forward",  name:"up_button"},   // the first 4 are the movement keys (left column)
		{label:"Backward", name:"down_button"},   // the down key
		{label:"Left",     name:"left_button"},   // the left key
		{label:"Right",    name:"right_button"},   // the right key
		{label:"Attack",   name:"attack_button"},   // these 4 are the action keys (right column)
		{label:"Dash",     name:"dash_button"},   // dash
		{label:"Parry",    name:"parry_button"},   // parry / block
		{label:"Special",  name:"special_button"},   // the equipped special
	];
}


// gives control number _index the key _key. if another control already used that key the two swap,
// so two actions never end up on the same key
function controls_rebind(_index, _key){
	var list = controls_list();   // the list of controls
	var old_key = variable_global_get(list[_index].name);   // the key this control had before

	for (var i = 0; i < array_length(list); i++) {   // look at every other control
		if (i != _index && variable_global_get(list[i].name) == _key) {   // another control already uses the new key?
			variable_global_set(list[i].name, old_key);   // it gets this control's old key (a swap)
		}
	}
	variable_global_set(list[_index].name, _key);   // this control gets the new key

	controls_save();   // save to controls.ini straight away
}


// keys are saved in controls.ini so they stay changed next time the game starts
function controls_save(){
	var list = controls_list();   // the list of controls
	ini_open("controls.ini");   // open (or create) the save file
	for (var i = 0; i < array_length(list); i++) {   // each control
		ini_write_real("controls", list[i].name, variable_global_get(list[i].name));   // section "controls", the variable's name, its key code
	}
	ini_close();   // close the file, which saves it
}


// call after the default keys are set, it replaces them with the saved ones (if there are any)
function controls_load(){
	var list = controls_list();   // the list of controls
	ini_open("controls.ini");   // open the save file (if it doesn't exist, every read below uses the default)
	for (var i = 0; i < array_length(list); i++) {   // each control
		var name = list[i].name;   // the global variable's name, e.g. "attack_button"
		variable_global_set(name, ini_read_real("controls", name, variable_global_get(name)));   // read the saved key, or keep the current one if nothing was saved
	}
	ini_close();   // close the file
}


// turns a key code into the text shown on the Settings page
function key_name(_key){
	if (_key >= ord("A") && _key <= ord("Z")) return chr(_key);   // letters show as themselves
	if (_key >= ord("0") && _key <= ord("9")) return chr(_key);   // so do number keys
	if (_key >= vk_numpad0 && _key <= vk_numpad9) return "Num " + string(_key - vk_numpad0);   // numpad keys
	if (_key >= vk_f1 && _key <= vk_f12) return "F" + string(_key - vk_f1 + 1);   // F1 to F12

	// everything else: the name of that key
	switch (_key) {
		// the arrow keys
		case vk_left:      return "Left";
		case vk_right:     return "Right";
		case vk_up:        return "Up";
		case vk_down:      return "Down";
		// space, enter, tab and backspace
		case vk_space:     return "Space";
		case vk_enter:     return "Enter";
		case vk_tab:       return "Tab";
		case vk_backspace: return "Backspace";
		// Shift, Ctrl and Alt: the left, right and either-side versions all show the same name
		case vk_shift:   case vk_lshift:   case vk_rshift:   return "Shift";
		case vk_control: case vk_lcontrol: case vk_rcontrol: return "Ctrl";
		case vk_alt:     case vk_lalt:     case vk_ralt:     return "Alt";
		// Insert and Delete
		case vk_insert:    return "Insert";
		case vk_delete:    return "Delete";
		// Home, End, Page Up and Page Down
		case vk_home:      return "Home";
		case vk_end:       return "End";
		case vk_pageup:    return "Page Up";
		case vk_pagedown:  return "Page Down";
		// punctuation keys have no vk_ constant, so their Windows key codes are used
		case 186: return ";";   // semicolon
		case 188: return ",";   // comma
		case 189: return "-";   // minus
		case 190: return ".";   // full stop
		case 191: return "/";   // slash
		case 222: return "'";   // apostrophe
	}
	return "Key " + string(_key);   // anything not listed: just its key code
}


// draws a control's CURRENT key next to its HUD orb (main_character_Obj Draw GUI), so a rebound key shows up there too.
// one-letter keys are drawn at full size; longer names ("Space", "Shift", "Page Down") shrink to fit _max_w
function draw_hud_key(_x, _y, _key, _scale = 1.5, _max_w = 40){
	var _text = key_name(_key);   // the key's name, same as on the Settings page
	var _w = menu_text_width(_text) * _scale;   // how wide it would be
	if (_w > _max_w) _scale *= _max_w / _w;   // too wide: shrink it so it doesn't run into the next orb
	draw_menu_text(_x, _y, _text, c_white, _scale, fa_center);
}



// ---------------- pause menu pages ----------------
// these run inside Settings_Obj, so they use its layout variables (see its Create event)

// handles clicks and key presses on the Settings / Options pages. the main page uses the button objects instead
function pause_menu_step(){

	// skip a couple of steps after switching page so the click that opened it doesn't also click something on it
	if (input_delay > 0) {
		input_delay--;   // count down
		return;   // skip this step
	}
	if (menu_page == "main") return;   // the main page uses the button objects instead

	// waiting for a new key: the next key pressed becomes the control (Esc is handled in the Step event, it cancels)
	if (waiting_for_key != -1 && keyboard_check_pressed(vk_anykey)) {
		// look for which key it was (lowest code first, so left/right Shift, Ctrl and Alt come out as plain Shift/Ctrl/Alt)
		for (var key = 8; key < 256; key++) {
			if (key != global.pauseGameBtn && keyboard_check_pressed(key)) {   // any key except Esc (Esc cancels, in Settings_Obj's Step)
				controls_rebind(waiting_for_key, key);   // give the control that key (swapping if needed)
				waiting_for_key = -1;   // done waiting
				break;   // stop looking
			}
		}
	}

	// clicks on the Settings / Options pages
	if (mouse_check_button_pressed(mb_left)) {

		if (back_button_hovered()) {   // the Back button
			open_page("main");   // back to the main page
			return;
		}

		if (menu_page == "settings") {   // on the controls page
			var mx = device_mouse_x_to_gui(0);   // mouse position on the GUI
			var my = device_mouse_y_to_gui(0);   // (y)

			waiting_for_key = -1;	// clicking somewhere else cancels
			for (var i = 0; i < array_length(controls); i++) {   // check each control's row
				var r = ctrl_rows[i];   // this row's position
				if (point_in_rectangle(mx, my, r.x, r.y, r.x + ctrl_row_w, r.y + ctrl_row_h)) {   // the click was on this row
					waiting_for_key = i;   // wait for a key for this control
				}
			}
		}
	}
}


// Settings page: "Settings" in the top left, movement keys on the left, attack / dash / parry on the right
function draw_settings_page(){

	draw_menu_text(page_title_x, page_title_y, "Settings", c_white, 3, fa_left);   // the page title, big, in the top left

	var gold = make_colour_rgb(230, 190, 90);   // a gold colour for the headings
	draw_menu_text(ctrl_col_x[0] + ctrl_row_w / 2, ctrl_header_y, "Movement", gold, 2, fa_center);   // heading over the left column
	draw_menu_text(ctrl_col_x[1] + ctrl_row_w / 2, ctrl_header_y, "Actions", gold, 2, fa_center);   // heading over the right column

	var mx = device_mouse_x_to_gui(0);   // mouse position on the GUI
	var my = device_mouse_y_to_gui(0);   // (y)

	for (var i = 0; i < array_length(controls); i++) {   // draw each control's row
		var r = ctrl_rows[i];   // this row's position
		var listening = (waiting_for_key == i);   // is this the one waiting for a key?
		var hover = point_in_rectangle(mx, my, r.x, r.y, r.x + ctrl_row_w, r.y + ctrl_row_h);   // is the mouse over the row?
		var col = (hover || listening) ? global.hover_color : c_white;   // highlight colour when hovered or waiting, white otherwise

		// name of the control on the left of the row
		draw_menu_text(r.x, r.y + ctrl_row_h / 2, controls[i].label, col, 2, fa_left);

		// the key it's set to, in a little box on the right of the row
		var bx = r.x + ctrl_row_w - ctrl_box_w;   // the key box's left edge, at the right of the row
		draw_sprite_stretched_ext(gui_dark_button_black_spr, 0, bx, r.y, ctrl_box_w, ctrl_row_h, listening ? global.hover_color : c_white, 1);   // the key box, highlighted while waiting

		var key_text = listening ? "Press a key" : key_name(variable_global_get(controls[i].name));   // the key's name, or "Press a key" while waiting
		var key_scale = (menu_text_width(key_text) * 2 <= ctrl_box_w - 16) ? 2 : 1;	// long names drop to small text so they fit
		draw_menu_text(bx + ctrl_box_w / 2, r.y + ctrl_row_h / 2, key_text, col, key_scale, fa_center);   // the key text, centred in the box
	}

	// the hint along the bottom of the frame changes while waiting for a key
	var hint = (waiting_for_key == -1)
		? "Click a control, then press a key. Esc: back"
		: "Press a key for " + controls[waiting_for_key].label + ". Esc: cancel";
	draw_menu_text(hint_x, hint_y, hint, c_ltgray, 1, fa_left);   // drawn small and grey

	draw_back_button();   // the Back button (below)
}


// Options page: empty for now, ready for whatever goes here later
function draw_options_page(){
	draw_menu_text(page_title_x, page_title_y, "Options", c_white, 3, fa_left);   // the page title
	draw_menu_text(startx_b + width_settings_background / 2, starty_b + height_settings_background / 2, "Nothing here yet", c_ltgray, 2, fa_center);   // a placeholder in the middle
	draw_back_button();   // the Back button
}


// true while the mouse is over the Back button (used by the click check and by the drawing)
function back_button_hovered(){
	return point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), back_x, back_y, back_x + back_w, back_y + back_h);   // true if the mouse is inside the Back button's box
}


// draws the Back button in the bottom right of the frame (on the Settings and Options pages)
function draw_back_button(){
	var col = back_button_hovered() ? global.hover_color : c_white;   // hover colour while the mouse is on it
	draw_sprite_stretched_ext(gui_dark_button_grey_spr, 0, back_x, back_y, back_w, back_h, col, 1);   // the button's sprite stretched to its size
	draw_button_label(back_x, back_y, back_w, back_h, "Back", col, 2);   // "Back" centred on it
}
