// Draw: the fountain, plus "Press E" above it while the player can use it
draw_self();   // the fountain sprite

if (can_use && !auto_heal) {   // usable, and not automatic
	draw_menu_text(x, y - sprite_height - 6, "Press E", c_white, 1, fa_center);   // the prompt, centred above it
}