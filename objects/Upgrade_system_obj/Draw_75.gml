
	//confirm question + Yes / No (Draw GUI End, so it's on top of the cards)
	if (phase == "confirm") {
		draw_set_font(global.font_medieval);

		draw_set_halign(fa_center);   // centred text
		draw_set_colour(c_white);   // white
		draw_text_transformed(display_get_gui_width() / 2, prompt_y, "Take " + chosen.upg.name + "?", 2, 2, 0);   // "Take <card name>?" under the big card
		draw_set_halign(fa_left);   // alignment back to left

		draw_set_colour(yes_hover ? global.hover_color : c_white);   // Yes in the hover colour while the mouse is on it
		draw_text_transformed(yes_x, btn_y, "Yes", btn_scale, btn_scale, 0);   // the Yes button
		draw_set_colour(no_hover ? global.hover_color : c_white);   // same for No
		draw_text_transformed(no_x, btn_y, "No", btn_scale, btn_scale, 0);   // the No button
	}

	// the cursor sprite at the mouse (the system cursor is hidden)
	var _mx = device_mouse_x_to_gui(0);   // mouse x on the GUI
	var _my = device_mouse_y_to_gui(0);   // (y)

	draw_sprite(gui_cursor_spr, 0, _mx, _my);   // the cursor

	draw_set_colour(c_white);   // put the colour back
