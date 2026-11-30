// settings_btn_obj: the Settings button on the pause menu. Settings_Obj (draw_buttons_settings) creates it while the game
// is paused, and sets its sprite, label, size (button_w / button_h) and position (gui_x / gui_y) every frame
hovered = false;   // is the mouse over it right now? (Step updates this)
gui_x = x;   // where it's drawn on the GUI layer (Settings_Obj moves it into place)
gui_y = y;   // (y)

button_decrease=20;   // pixels taken off the left and right of the clickable area, so the sprite's empty edges don't count