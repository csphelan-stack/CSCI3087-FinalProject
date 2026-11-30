// is the mouse over the button? (GUI coordinates, the same ones Draw GUI uses)
var mx = device_mouse_x_to_gui(0);   // mouse x on the GUI layer
var my = device_mouse_y_to_gui(0);   // (y)

hovered = point_in_rectangle(   // true while the mouse is inside the button's box
    mx, my,   // the point to test: the mouse
    gui_x+button_decrease, gui_y,   // the box's left edge (pulled in by button_decrease) and top
    gui_x + button_w-button_decrease,   // right edge, pulled in the same amount
    gui_y + button_h   // bottom edge
);


// clicked: switch the menu to the Settings (controls) page
if (hovered && mouse_check_button_pressed(mb_left)) {
    with (Settings_Obj) open_page("settings");   // show the controls page (open_page is in Settings_Obj's Create)
}
