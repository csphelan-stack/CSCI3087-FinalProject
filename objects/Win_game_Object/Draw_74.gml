// Draw GUI Begin: the end cutscene and the victory words.
// Drawn here (not in Draw GUI) so the pause menu, which draws in Draw GUI, always stays on top of it.
if (!cutscene_started) {
    exit;
}

var _gw  = display_get_gui_width();
var _gh  = display_get_gui_height();
var _fps = game_get_speed(gamespeed_fps);

var _frame_steps = max(1, round(frame_time * _fps));
var _fade_steps  = max(1, round(min(fade_time, frame_time) * _fps));

// which picture we're on, and how far into it
var _f    = min(cut_t div _frame_steps, cutscene_frames - 1);
var _into = cut_t - _f * _frame_steps;
var _a    = (_f == 0 || fade_time <= 0) ? 1 : clamp(_into / _fade_steps, 0, 1);   // the new picture fades in

// ---------- black over the whole room ----------
draw_set_alpha(1);
draw_set_colour(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

// ---------- the pictures (stretched to fill the screen, kept sharp) ----------
var _filter = gpu_get_texfilter();
gpu_set_texfilter(false);

if (_f > 0 && _a < 1) {
    draw_sprite_stretched_ext(end_cutscene_spr, _f - 1, 0, 0, _gw, _gh, c_white, 1);   // the last picture underneath
}
draw_sprite_stretched_ext(end_cutscene_spr, _f, 0, 0, _gw, _gh, c_white, _a);

gpu_set_texfilter(_filter);

// ---------- the door's light gently pulsing (from picture 1 on) ----------
var _door_seen = (_f >= 2) ? 1 : ((_f == 1) ? _a : 0);

if (door_glow && _door_seen > 0) {
    var _scale = _gw / sprite_get_width(end_cutscene_spr);
    var _pulse = 0.5 + 0.5 * sin((cut_t / _fps) * 2 * pi / glow_period);

    gpu_set_blendmode(bm_add);
    draw_set_alpha((0.08 + 0.12 * _pulse) * _door_seen);
    draw_circle_colour(_gw * door_x, _gh * door_y, glow_radius * _scale, make_colour_rgb(255, 190, 80), c_black, false);
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1);
}

// ---------- the victory words, after the last picture ----------
if (text_shown) {

    // darken the bottom of the picture a little so the words are easy to read
    var _band = clamp((cut_t - cutscene_frames * _frame_steps) / (0.6 * _fps), 0, 1) * 0.65;
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_colour(0,   _gh * 0.55, c_black, 0);
    draw_vertex_colour(_gw, _gh * 0.55, c_black, 0);
    draw_vertex_colour(0,   _gh,        c_black, _band);
    draw_vertex_colour(_gw, _gh,        c_black, _band);
    draw_primitive_end();

    // Display the main victory message using aqua text, centered at the specified position.
    draw_menu_text(400, 300, "DUNGEON CONQUERED!!!!!!!", c_orange, size, fa_center);

    // Display the restart instructions beneath the victory message.
    draw_menu_text(400, 400, "R to Restart", c_orange, size, fa_center);
}

draw_set_colour(c_white);
draw_set_alpha(1);
