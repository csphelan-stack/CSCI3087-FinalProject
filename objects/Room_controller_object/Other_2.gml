// Set the window scaling factor (3x the base resolution).
screen_multiple = 3;

// Calculate the window dimensions using the game's base resolution.
var win_w = global.BASE_W * screen_multiple;
var win_h = global.BASE_H * screen_multiple;

// Resize the game window to match the calculated dimensions.
window_set_size(win_w, win_h);

// Set the viewport to fill the entire window without leaving any unused space.
view_wport[0] = win_w;
view_hport[0] = win_h;
view_xport[0] = 0;
view_yport[0] = 0;

// Keep the application surface at the original base resolution.
// GameMaker scales this surface to fit the larger window.
if (application_surface != -1) {
    surface_resize(application_surface, global.BASE_W, global.BASE_H);
}