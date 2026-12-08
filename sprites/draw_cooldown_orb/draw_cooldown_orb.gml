/// @desc Draws a circular cooldown indicator with an icon
/// @param {real} _cx        center x (GUI coords)
/// @param {real} _cy        center y (GUI coords)
/// @param {real} _r         radius in pixels
/// @param {real} _remaining frames left on the cooldown
/// @param {real} _total     full cooldown length in frames
/// @param {asset} _icon     sprite for the center (-1 for none)
/// @param {bool}  _show_secs false hides the seconds number (for very short cooldowns like the normal attack)
function draw_cooldown_orb(_cx, _cy, _r, _remaining, _total, _icon = -1, _off_x = 0, _off_y = 0, _frame = 0, _show_secs = true) {

    var _ready = (_remaining <= 0);   // true once the cooldown has finished
    var _frac  = clamp(_remaining / max(_total, 1), 0, 1);   // how much of the cooldown is left, 0 to 1

    // background disc
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_circle(_cx, _cy, _r, false);
    draw_set_alpha(1);

    // icon: full brightness when ready, faint afterimage while cooling down
    if (_icon != -1) {
        var _fit = 0.8;   // how much of the orb's diameter the icon fills
        var _s   = (_r * 2 * _fit) / max(sprite_get_width(_icon), sprite_get_height(_icon));   // scale the icon so it fits inside the orb
        var _ix = _cx - (sprite_get_width(_icon)  * _s) / 2 + sprite_get_xoffset(_icon) * _s + _off_x;   // the icon's x, centred on the orb (allowing for its origin), plus the offset
        var _iy = _cy - (sprite_get_height(_icon) * _s) / 2 + sprite_get_yoffset(_icon) * _s + _off_y;   // (y)

        var _col   = _ready ? c_white : c_gray;   // slight darkening while on cooldown
        var _alpha = _ready ? 1 : 0.3;            // the afterimage opacity
        draw_sprite_ext(_icon, 0, _ix, _iy, _s, _s, 0, _col, _alpha);   // the icon
    }

    // radial sweep over the part still on cooldown
    if (!_ready) {
        var _steps = 40;   // the dark sweep is a fan of 40 thin triangles
        draw_primitive_begin(pr_trianglefan);   // start the fan
        draw_vertex_color(_cx, _cy, c_black, 0.55);   // its centre: the middle of the orb, black and 55% visible
        for (var i = 0; i <= _steps; i++) {   // then points round the edge
            var _a = 90 - (360 * _frac * (i / _steps));   // from the top (90 degrees), going clockwise as far as the time left
            draw_vertex_color(_cx + lengthdir_x(_r, _a), _cy + lengthdir_y(_r, _a), c_black, 0.55);   // a point on the edge
        }
        draw_primitive_end();   // draw the fan
    }

    // ring: gold when ready, gray while cooling down
    draw_set_color(_ready ? c_yellow : c_gray);
    draw_circle(_cx, _cy, _r, true);

    // countdown seconds
    if (!_ready && _show_secs) {
        var _secs = ceil(_remaining / game_get_speed(gamespeed_fps));   // seconds left, rounded up
        draw_set_halign(fa_center);   // centre the text
        draw_set_valign(fa_middle);   // (up and down too)
        draw_set_color(c_white);   // in white
        draw_text(_cx, _cy, string(_secs));   // the seconds in the middle of the orb
        draw_set_halign(fa_left);   // put the alignment back
        draw_set_valign(fa_top);   // (up and down)
    }

    draw_set_color(c_white);   // put the colour back
}