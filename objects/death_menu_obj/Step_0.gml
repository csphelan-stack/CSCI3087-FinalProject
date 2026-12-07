// Get the number of available menu options.
var _count = array_length(menu_items);

// Check for navigation and confirmation input from keyboard or controller.
var _up   = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W")) || gamepad_button_check_pressed(0, gp_padu);
var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || gamepad_button_check_pressed(0, gp_padd);
var _ok   = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(0, gp_face1);

// Move the selection up or down, wrapping around at either end.
if (_up)   selected = (selected <= 0) ? _count - 1 : selected - 1;
if (_down) selected = (selected + 1) mod _count;

// Get the mouse position in GUI coordinates and check whether it moved.
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _mouse_moved = (_mx != prev_mx || _my != prev_my);
prev_mx = _mx;
prev_my = _my;

// Find which menu button the mouse is currently hovering over.
var _over = -1;
for (var i = 0; i < _count; i++) {
    var _cy = btn_start_y + i * (btn_h + btn_gap);
    if (point_in_rectangle(_mx, _my,
        display_get_gui_width()/2 - btn_w/2, _cy - btn_h/2,
        display_get_gui_width()/2 + btn_w/2, _cy + btn_h/2)) {
        _over = i;
    }
}

// Only update the selection from the mouse when it actually moves.
if (_mouse_moved) selected = _over;

// Activate the hovered option when the left mouse button is clicked.
if (_over != -1 && mouse_check_button_pressed(mb_left)) {
    activate_item(_over);
    exit;
}

// Activate the currently selected option with keyboard or controller input.
if (_ok && selected != -1) activate_item(selected);