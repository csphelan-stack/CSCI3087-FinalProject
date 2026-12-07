// Get the total number of available menu options.
var _count = array_length(menu_items);

// Check for navigation and confirmation inputs from the keyboard or gamepad.
var _up   = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W")) || gamepad_button_check_pressed(0, gp_padu);
var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || gamepad_button_check_pressed(0, gp_padd);
var _ok   = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(0, gp_face1);

// Move the selected menu option up or down, wrapping around when reaching either end.
if (_up)   selected = (selected <= 0) ? _count - 1 : selected - 1;
if (_down) selected = (selected + 1) mod _count;   // If nothing is selected (-1), moving down selects the first option.

// Get the mouse position relative to the GUI and check whether it has moved.
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _mouse_moved = (_mx != prev_mx || _my != prev_my);

// Store the current mouse position for comparison during the next frame.
prev_mx = _mx;
prev_my = _my;

// Check each menu button to determine whether the mouse is hovering over it.
var _over = -1;
for (var i = 0; i < _count; i++) {
    // Calculate the vertical center of the current button.
    var _cy = btn_start_y + i * (btn_h + btn_gap);

    // Check whether the mouse position falls within the button's boundaries.
    if (point_in_rectangle(_mx, _my,
        display_get_gui_width()/2 - btn_w/2, _cy - btn_h/2,
        display_get_gui_width()/2 + btn_w/2, _cy + btn_h/2)) {
        _over = i;
    }
}

// Update the highlighted option when the mouse moves.
// Moving off all buttons clears the selection.
if (_mouse_moved) selected = _over;

// Activate the button under the mouse when the left mouse button is clicked.
if (_over != -1 && mouse_check_button_pressed(mb_left)) {
    activate_item(_over);
    exit;
}

// Activate the currently highlighted option when the confirm input is pressed.
if (_ok && selected != -1) activate_item(selected);