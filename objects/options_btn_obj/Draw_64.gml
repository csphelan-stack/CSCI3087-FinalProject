// Draw GUI: draws the Options button on the pause menu (GUI layer, so it stays put on screen)

var col = hovered ? global.hover_color : c_white;   // the hover colour while the mouse is over it, white otherwise

// the button's sprite, stretched to button_w x button_h and tinted with col
draw_sprite_ext(
    sprite_index, 0,   // its sprite, first frame
    gui_x, gui_y,   // where on the screen
    button_w / sprite_width,   // stretched to button_w wide
    button_h / sprite_height,   // and button_h tall
    0, col, 1   // no rotation, tinted col, fully visible
);

draw_button_label(gui_x, gui_y, button_w, button_h, label, col, label_scale);   // the button's text, centred on it (draw_button_label is in draw_buttons_settings_script)

