

// ============================================================
// SPECIAL ATTACKS: which one runs depends on special_equipped (see the SpecialState enum in the player's Create)
// the player only has ONE special state (PlayerState.SPECIAL). these two functions pick the equipped special
// to add a new special: give it a name in SpecialState, then add a case to both switches below
// ============================================================

/// runs ONCE when the special key is pressed: starts whichever special is equipped
function startSpecial(){
	state = PlayerState.SPECIAL;   // now in the special state, so the player's Step calls specialStateMC() every step

	// run the start function of whichever special the card gave him
	switch (special_equipped) {
		case SpecialState.TSUNAMI:     // this script, below
			startTsunamiCharge();   // starts charging (further down this script)
			break;

		case SpecialState.BUTTERFLY:   // special_attack_butterfly_script
			startButterfly();   // starts the Butterfly Effect's window
			break;

		case SpecialState.DANCE:       // special_dance_attack_script
			startDance();   // starts the Dance of Dragons
			break;

		default:   // no special equipped (or one without code yet): back to normal
			state = PlayerState.NORMAL;   // nothing to run, so leave the special state straight away
			break;
	}
}

/// runs EVERY step while state == PlayerState.SPECIAL
function specialStateMC(){
	// run this step's code for whichever special is equipped
	switch (special_equipped) {
		case SpecialState.TSUNAMI:
			// charging until it's full, then the wave
			if (tsunami_charged) tsunamiStateMC();
			else tsunamiChargeStateMC();
			break;
		case SpecialState.BUTTERFLY:
			// the window runs in the background (butterflyStep). he's only in this state for the rewind and the choice
			butterflyPhaseStep();
			break;
		case SpecialState.DANCE:
			// wind-up, then dashing and striking enemy to enemy
			danceStateMC();
			break;
		default:
			state = PlayerState.NORMAL;
			break;
	}
}


// ============================================================
// BLADED TSUNAMI (SpecialState.TSUNAMI): hold S to charge, and the moment it's full he becomes a tsunami
// ============================================================
// hold the special key -> charges for tsunami_charge_time steps (charge circle + glow, he raises his guard)
// fully charged -> a wave bursts out and he goes STRAIGHT into the tsunami (no need to let go):
//                  he whirls round for tsunami_time steps. every tsunami_tick_time steps a wave crashes out,
//                  hitting everything in tsunami_radius and throwing it outward (tsunamiHit)
//                  in between, the undertow drags every enemy in tsunami_pull_radius back in toward him
//                  (tsunamiPull), so they get thrown out, sucked back in, and hit again
//                  you can still steer him slowly
// let go before it's full -> nothing happens (no cooldown)
// hit while charging -> the charge is lost (short cooldown, see Enemy_damage_applying)
// after the tsunami -> the heavy cooldown (tsunami_cooldown_t)
// the charge circle, glow and sword colours are the fx functions at the bottom of this script
// picking the Bladed Tsunami card equips it (special_equipped = SpecialState.TSUNAMI)
// the numbers and colours are in the player's Create, under "Bladed Tsunami"
// ============================================================

/// runs ONCE when the special key is pressed (called by startSpecial)
function startTsunamiCharge(){
	audio_play_sound(snd_charge, 15, true);   // the charge-up hum (true = keeps looping until it's stopped)

	// which of the 4 directions he faces (0 right, 1 up, 2 left, 3 down), used for the wind-up pose and the launch
	tsunami_dir4 = round(facing / 90) mod 4;
	tsunami_charge_timer = 0;   // steps spent charging so far
	tsunami_charged = false;   // not full yet
	sword_sweep = 0;   // colour band starts at the bottom
	sword_hue = 0;     // on the first sword_palette colours

	// the guard-raise animation is the wind-up, sped up or slowed down to last exactly tsunami_charge_time
	sprite_index = parry_raise_spr[tsunami_dir4];
	image_index = 0;
	// at image_speed 1 the sprite plays sprite_get_speed frames a second. this scales it so all image_number
	// frames fit exactly into the charge time (tsunami_charge_time steps / the game's steps per second)
	image_speed = image_number / (sprite_get_speed(sprite_index) * tsunami_charge_time / game_get_speed(gamespeed_fps));
}

/// runs EVERY step while charging
function tsunamiChargeStateMC(){
	if (global.gameIsPaused) return;   // paused: the charge waits where it is

	// let go before it's full: just stop, no cooldown
	if (!keyboard_check(global.special_button))
	{
		audio_stop_sound(snd_charge);
		state = PlayerState.NORMAL;
		image_speed = 1;
		return;
	}

	// one more step of charging. once it reaches tsunami_charge_time the charge is full
	tsunami_charge_timer += 1;
	if (tsunami_charge_timer >= tsunami_charge_time) {
		// fully charged: a wave bursts out and he goes straight into the tsunami
		tsunami_charged = true;
		fxShockwaveBurst(tsunami_colour, parry_circle_radius, parry_circle_radius * 3);   // a ring bursts out of him, from the charge circle's size out to 3 times it
		startTsunami();   // straight into the tsunami (below)
	}
}

/// runs ONCE the moment the charge is full
function startTsunami(){
	audio_stop_sound(snd_charge);   // the charge hum stops
	audio_play_sound(snd_spin, 20, true);   // the whirling sound, looping until the tsunami ends
	tsunami_timer = tsunami_time;   // how many steps the tsunami lasts (counted down in tsunamiStateMC)
	tsunami_angle = tsunami_dir4 * 90;   // starts facing the way he was
	tsunami_tick_timer = 0;              // the first wave crashes straight away
	tsunami_ghost_timer = 0;   // the first afterimage appears straight away too
	image_speed = 0;                     // the pose is picked by hand every step while he whirls

	// launched off the way he was facing
	tsunami_vx = lengthdir_x(tsunami_launch, tsunami_dir4 * 90);
	tsunami_vy = lengthdir_y(tsunami_launch, tsunami_dir4 * 90);
	tsunami_wobble_dir = random(360);   // the current that shoves him around starts off in a random direction

	// a second, smaller ring in one of the wave colours as he launches
	fxShockwaveBurst(tsunami_wave_colours[3], parry_circle_radius * 0.5, parry_circle_radius * 2);

	// a splash of water out of him
	tsunamiSplash(x, y - 14, 16, 2, 5);
}

/// runs EVERY step while the tsunami is going
function tsunamiStateMC(){
	if (global.gameIsPaused) return;   // paused: he freezes mid-whirl

	// turn: show the attack pose for whichever way he's facing right now
	tsunami_angle = (tsunami_angle + tsunami_turn_rate) mod 360;   // spins round by tsunami_turn_rate degrees each step
	var _dir4 = floor(tsunami_angle / 90 + 0.5) mod 4;   // which of the 4 directions that angle is closest to
	facing = _dir4 * 90;   // so everything that reads facing knows which way he points
	sprite_index = attack_spr[_dir4];   // his attack sprite for that direction
	image_index = tsunami_frame;   // always the same frame of it (tsunami_frame): the one with the sword held out
	fxRainbowSwordStep();   // moves the colour band up his sword (bottom of this script)

	// movement: faster than walking but slippery. the keys only NUDGE him (tsunami_accel),
	// he keeps sliding (tsunami_drag) and the current shoves him around (tsunami_wobble)
	var _h = keyboard_check(global.right_button) - keyboard_check(global.left_button);   // -1 = left key, 1 = right key, 0 = neither (or both)
	var _v = keyboard_check(global.down_button)  - keyboard_check(global.up_button);   // -1 = up key, 1 = down key, 0 = neither (or both)
	if (_h != 0 || _v != 0) {
		var _d = point_direction(0, 0, _h, _v);   // the direction the keys are pointing
		tsunami_vx += lengthdir_x(tsunami_accel, _d);   // a small nudge that way (x part)
		tsunami_vy += lengthdir_y(tsunami_accel, _d);   // (y part)
	}

	// the wobble pushes him in a direction that slowly wanders round, so he drifts off course
	tsunami_wobble_dir += random_range(-25, 25);
	tsunami_vx += lengthdir_x(tsunami_wobble, tsunami_wobble_dir);
	tsunami_vy += lengthdir_y(tsunami_wobble, tsunami_wobble_dir);

	// drag: keep only part of the speed each step, so he slows down unless the keys or the current keep pushing
	tsunami_vx *= tsunami_drag;
	tsunami_vy *= tsunami_drag;

	// top speed
	var _spd = point_distance(0, 0, tsunami_vx, tsunami_vy);   // how fast he's going right now
	if (_spd > tsunami_speed) {
		tsunami_vx = tsunami_vx / _spd * tsunami_speed;   // same direction, but scaled down to exactly tsunami_speed
		tsunami_vy = tsunami_vy / _spd * tsunami_speed;
	}

	// move by the speed worked out above, stopping at walls
	move_and_collide(tsunami_vx, tsunami_vy, wall_obj);

	// the undertow: drags enemies back in toward him every step
	tsunamiPull();

	// a wave crashes out every tsunami_tick_time steps: damage, and everything in reach gets thrown out
	tsunami_tick_timer -= 1;   // counts down to the next wave
	if (tsunami_tick_timer <= 0) {
		tsunami_tick_timer = tsunami_tick_time;   // start the countdown to the one after
		tsunamiHit();   // damage and throw everything in reach (below)
		// a ring bursts out with it, cycling through the wave colours
		fxShockwaveBurst(tsunami_wave_colours[tsunami_timer mod array_length(tsunami_wave_colours)], tsunami_radius * 0.5, tsunami_radius * 1.4);
	}

	// water being sucked in from the edge of the undertow
	repeat (2) {
		var _a = random(360);   // a random direction
		var _r = tsunami_pull_radius * random_range(0.8, 1);   // near the edge of the undertow
		// a droplet there that gets sucked in to him (the y offset is squashed by 0.45 so the circle looks flat on the ground)
		tsunamiDropAdd(x + lengthdir_x(_r, _a), y - 14 + lengthdir_y(_r, _a) * 0.45, 0, 0, true);
	}

	// coloured afterimages, like the dash, so he leaves a wake behind him
	tsunami_ghost_timer -= 1;   // counts down to the next afterimage
	if (tsunami_ghost_timer <= 0) {
		tsunami_ghost_timer = tsunami_ghost_gap;   // next one in tsunami_ghost_gap steps
		var _g = instance_create_depth(x, y, depth + 1, dash_afterimage_obj);   // the afterimage object, just behind him
		_g.sprite_index = sprite_index;   // same sprite as him
		_g.image_index  = image_index;   // same frame
		_g.image_xscale = image_xscale;   // same size and flip
		_g.image_yscale = image_yscale;   // (same for the height)
		_g.image_alpha  = 0.5;   // half see-through
		_g.start_alpha  = 0.5;   // the see-through amount its fade starts from
		_g.ghost_colour = tsunami_ghost_colour[(tsunami_timer div tsunami_ghost_gap) mod array_length(tsunami_ghost_colour)];   // takes the next colour from tsunami_ghost_colour, so the wake cycles through them
		_g.fade_time    = 10;   // fades out over 10 steps
		_g.hold         = 0;   // starts fading straight away (no pause first)
	}

	// done: back to normal and the heavy cooldown starts
	tsunami_timer -= 1;   // one step less of tsunami
	if (tsunami_timer <= 0) {
		audio_stop_sound(snd_spin);   // the whirling sound stops
		state = PlayerState.NORMAL;   // back to walking around
		image_speed = 1;   // animations play at normal speed again
		special_cooldown = tsunami_cooldown_t;   // the long cooldown before the special can be used again

		// one last wave as it breaks
		fxShockwaveBurst(tsunami_colour, tsunami_radius, tsunami_pull_radius);
		tsunamiSplash(x, y - 14, 20, 2, 6);

		// he skids out of it: hand his speed over to the knockback push, which fades it out
		push_x = tsunami_vx;
		push_y = tsunami_vy;
		tsunami_vx = 0;
		tsunami_vy = 0;
	}
}

/// one wave crashing out: hits every enemy within tsunami_radius of his middle and throws it outward
function tsunamiHit(){
	var _list = ds_list_create();   // a temporary list to collect the enemies the wave reaches (freed at the end)
	var _n = collision_circle_list(x, y - 14, tsunami_radius, Enemy_base_obj, false, true, _list, false);   // every enemy touching a circle of tsunami_radius round his middle (14 px above his feet)

	// go through each enemy that was caught
	for (var i = 0; i < _n; i++) {
		var _e = _list[| i];   // the enemy at position i in the list
		if (_e.state == ENEMY_STATE.DEAD) continue;   // already dying: leave it alone

		_e.hp -= tsunami_damage;   // the wave's damage

		// thrown outward, away from the middle of the wave (the undertow brings it back)
		var _kb_dir = point_direction(x, y, _e.x, _e.y);
		_e.kb_x = lengthdir_x(tsunami_knockback, _kb_dir);
		_e.kb_y = lengthdir_y(tsunami_knockback, _kb_dir);
		with (_e) enemy_change_state(ENEMY_STATE.HURT);   // HURT: it stops chasing and slides with the knockback

		damagePopupAdd(_e, tsunami_damage, false);   // the damage number above it

		// a little splash off it, flying the way it's thrown
		tsunamiSplash(_e.x, _e.y - 12, 3, 1, 3);
	}

	ds_list_destroy(_list);   // free the list's memory (ds lists aren't cleaned up automatically)
}

/// the undertow: every enemy within tsunami_pull_radius gets dragged back in toward him, swirling round as it comes
/// enemies that were just thrown out fly out first (their knockback is stronger), then get pulled back
function tsunamiPull(){
	// copy what the pull needs into local variables. inside with() below, x and y mean the ENEMY's,
	// so the player's position and settings have to be saved before it
	var _px     = x;
	var _py     = y;
	var _radius = tsunami_pull_radius;   // how far the undertow reaches
	var _speed  = tsunami_pull_speed;   // how fast it pulls
	var _min    = tsunami_pull_min;   // closer than this and it stops pulling
	var _swirl  = tsunami_pull_swirl;   // how many degrees off-centre it pulls, so they spiral in

	// every enemy in the room runs this block, as itself
	with (Enemy_base_obj) {
		if (state == ENEMY_STATE.DEAD) continue;   // dying ones stay where they are

		var _d = point_distance(x, y, _px, _py);   // how far this enemy is from him
		if (_d > _radius || _d < _min) continue;   // out of reach, or already right up against him

		// pulled harder the further out it is, like the water rushing back
		var _dir = point_direction(x, y, _px, _py) + _swirl;   // the swirl curves them round him as they come in
		var _s = _speed * (0.5 + 0.5 * _d / _radius);   // half speed right next to him, full speed at the edge
		var _dx = lengthdir_x(_s, _dir);   // that speed and direction split into x and y
		var _dy = lengthdir_y(_s, _dir);

		// walls stop it, the same way enemies normally move
		if (!place_meeting(x + _dx, y, wall_obj)) x += _dx;
		if (!place_meeting(x, y + _dy, wall_obj)) y += _dy;
	}
}


// ---- the water: little droplets, either sucked in toward him or splashing out ----

/// adds one droplet. _inward = true: it's sucked toward him (the undertow); false: it flies off with (_vx, _vy) and falls
function tsunamiDropAdd(_x, _y, _vx, _vy, _inward){
	if (array_length(tsunami_drops) >= tsunami_drop_max) return;   // too many droplets already: skip this one (keeps it fast)
	var _life = _inward ? irandom_range(20, 30) : irandom_range(18, 28);   // how many steps it lasts: sucked-in ones a little longer
	array_push(tsunami_drops, {   // add the droplet to the list, as a struct
		x: _x, y: _y,   // where it is now
		px: _x, py: _y,   // where it was last step, so it can be drawn as a streak
		vx: _vx, vy: _vy,   // how far it moves each step
		inward: _inward,   // sucked in, or splashing out
		life: _life, max_life: _life,   // steps left, and the starting amount (used to fade it)
		col: tsunami_wave_colours[irandom(array_length(tsunami_wave_colours) - 1)]   // a random one of the wave colours
	});
}

/// a burst of droplets flying out of (_x, _y) in every direction
function tsunamiSplash(_x, _y, _count, _spd_min, _spd_max){
	repeat (_count) {   // one droplet each time round
		var _a = random(360);   // a random direction
		var _s = random_range(_spd_min, _spd_max);   // and a random speed between the two given
		// fling it that way (the -1 throws it slightly upward so it arcs, then falls)
		tsunamiDropAdd(_x, _y, lengthdir_x(_s, _a), lengthdir_y(_s, _a) - 1, false);
	}
}

/// moves the droplets (called from the player's Step, so they finish after the tsunami ends)
function tsunamiDropsStep(){
	if (global.gameIsPaused) return;   // paused: the droplets freeze

	// where sucked-in droplets head for: his middle
	var _tx = x;
	var _ty = y - 14;
	// go backwards through the list, so deleting a finished droplet doesn't skip the next one
	for (var i = array_length(tsunami_drops) - 1; i >= 0; i--) {
		var _p = tsunami_drops[i];   // this droplet (a struct, so changes to it stick)
		// remember where it was, so it can be drawn as a streak from there
		_p.px = _p.x;
		_p.py = _p.y;

		if (_p.inward) {   // a sucked-in droplet
			// swirls in toward him, faster as it gets close
			var _dir = point_direction(_p.x, _p.y, _tx, _ty) + 35;
			var _d = point_distance(_p.x, _p.y, _tx, _ty);
			var _s = 2 + 4 * (1 - min(1, _d / tsunami_pull_radius));   // speed: 2 at the edge of the undertow, up to 6 right next to him
			_p.vx = lerp(_p.vx, lengthdir_x(_s, _dir), 0.3);   // steer its speed 30% of the way toward that each step (x part)
			_p.vy = lerp(_p.vy, lengthdir_y(_s, _dir), 0.3);   // (y part)
			if (_d < 10) _p.life = 0;   // reached him
		} else {
			// splashing out: slows and falls
			_p.vx *= 0.93;   // a little slower each step
			_p.vy = _p.vy * 0.93 + 0.12;   // slower too, and gravity pulls it down
		}

		// move it, count down its life, and remove it from the list once its life runs out
		_p.x += _p.vx;
		_p.y += _p.vy;
		_p.life -= 1;
		if (_p.life <= 0) array_delete(tsunami_drops, i, 1);
	}
}

/// draws the droplets as short glowing streaks (Draw, any state)
function tsunamiDropsDraw(){
	var _n = array_length(tsunami_drops);   // how many droplets there are
	if (_n == 0) exit;   // none: nothing to draw

	gpu_set_blendmode(bm_add);   // additive blending: colours add up, so they glow
	// draw each droplet
	for (var i = 0; i < _n; i++) {
		var _p = tsunami_drops[i];   // this droplet
		var _f = _p.life / _p.max_life;   // 1 when new, 0 when it's about to vanish
		draw_set_colour(_p.col);   // its colour
		draw_set_alpha(0.8 * _f);   // fades out as it dies
		draw_line_width(_p.px - _p.vx, _p.py - _p.vy, _p.x, _p.y, 1 + _f);   // a short line from a bit behind it to where it is, thicker while it's new
	}
	// put the drawing settings back so other drawing isn't affected
	draw_set_alpha(1);
	draw_set_colour(c_white);
	gpu_set_blendmode(bm_normal);
}

/// the water swirling round him while the tsunami is going (Draw, after the player)
function tsunamiRingDraw(){
	var _cy = y - 14;   // around his middle

	gpu_set_blendmode(bm_add);   // additive blending so the ring glows

	// the edge of the undertow: a faint ring that breathes in and out, so you can see how far it reaches
	var _pr = tsunami_pull_radius * (0.95 + 0.05 * sin(current_time / 120));   // the undertow's reach, swelling and shrinking by 5% over time
	draw_set_colour(tsunami_colour);   // drawn in the tsunami colour
	draw_set_alpha(0.18);   // very faint
	draw_ellipse(x - _pr, _cy - _pr * 0.45, x + _pr, _cy + _pr * 0.45, true);   // an outline (true), squashed to 0.45 tall so it lies flat on the ground

	// the waves: four arcs chasing each other round, each in one of the card colours,
	// squashed like the charge circle so it looks flat on the ground
	var _arcs = array_length(tsunami_wave_colours);   // one arc per wave colour
	for (var a = 0; a < _arcs; a++) {   // draw each arc
		var _r = tsunami_radius * (0.8 + 0.2 * (a mod 2));   // alternating sizes, like rolling waves
		var _start = tsunami_angle + a * (360 / _arcs);   // where this arc starts: spaced evenly round, and turning with him
		// the arc's first point (y squashed by 0.45 so it lies flat)
		var _px = x + lengthdir_x(_r, _start);
		var _py = _cy + lengthdir_y(_r, _start) * 0.45;
		draw_set_colour(tsunami_wave_colours[a]);   // this arc's colour
		for (var s = 1; s <= 10; s++) {   // each arc is 10 short lines joined together
			var _ang = _start + s * 8;   // 8 degrees further round each time, so an 80 degree arc
			var _nx = x + lengthdir_x(_r, _ang);   // the next point round the arc (x)
			var _ny = _cy + lengthdir_y(_r, _ang) * 0.45;   // (y, squashed)
			draw_set_alpha(0.15 + 0.65 * s / 10);   // fades in toward the leading edge
			draw_line_width(_px, _py, _nx, _ny, 1 + 2 * s / 10);   // and gets thicker, like a wave's crest
			// the next line starts where this one ended
			_px = _nx;
			_py = _ny;
		}
	}

	// put the drawing settings back
	draw_set_alpha(1);
	draw_set_colour(c_white);
	gpu_set_blendmode(bm_normal);
}

/// Draw GUI: "Special ready" at the bottom center of the screen.
/// The cooldown countdown is shown by the cooldown orb, so it isn't drawn here
function specialHudDraw(){
	if (special_equipped == SpecialState.NONE) exit;   // no special yet, nothing to be ready
	if (special_cooldown > 0) exit;   // still cooling down, the orb shows the timer

	// bottom middle of the screen
	var _x = display_get_gui_width() / 2;
	var _y = display_get_gui_height() - 50;

	// a slow pulse between 60% and 100% visible, so it catches the eye
	var _pulse = 0.6 + 0.4 * abs(sin(current_time / 300));

	draw_set_alpha(_pulse);   // see-through by the pulse
	draw_menu_text(_x, _y, "Special ready", make_colour_rgb(230, 190, 90), 1, fa_center);   // the text in gold, centred
	draw_set_alpha(1);   // always reset
}

// ============================================================
// SHOCKWAVE / SPECIAL ATTACK VISUALS
// ============================================================
// these were the old charge-up parry's effects - the Bladed Tsunami special uses them now
// (see tsunamiChargeStateMC / tsunamiStateMC above, and the player's Draw event).
// they run as the player (they use his sword_* / u_* / parry_circle_radius variables from Create).
//
// how the special uses them:
//   Step (while charging):  _charge goes 0 -> 1, then fxRainbowSwordStep() once it's full
//   Draw (before draw_self): fxChargeCircleDraw(_charge, _charge >= 1)
//   Draw (the player):       if full fxRainbowSwordDraw() else draw_self(), then fxChargeGlowDraw(_charge)
//   when full / on release:  fxShockwaveBurst(...)
// ============================================================

/// the circle on the ground that fills up as it charges. _charge = 0 (empty) to 1 (full)
function fxChargeCircleDraw(_charge, _full){
	var _R = parry_circle_radius;   // the circle's full size

	gpu_set_blendmode(bm_add);   // additive blending: it glows
	draw_set_colour(tsunami_colour);   // in the tsunami colour

	// the outline: full size from the start, so you can see what's being filled
	draw_set_alpha(0.5);
	for (var i = 0; i < 2; i++) {   // two outlines 1 px apart, so the line is 2 px thick
		var _o = _R - i;
		draw_ellipse(x - _o, y - _o * 0.4, x + _o, y + _o * 0.4, true);   // squashed to 0.4 tall so it looks flat on the ground
	}

	// the fill: grows from the middle out to the outline as it charges
	var _r = _R * _charge;   // 0 when the charge starts, full size when it's done
	draw_set_alpha(_full ? 0.2 : 0.35);   // softer once full
	if (_r > 1) {
		draw_ellipse(x - _r, y - _r * 0.4, x + _r, y + _r * 0.4, false);   // a filled ellipse (false = not an outline)
	}

	// put the drawing settings back
	draw_set_alpha(1);
	draw_set_colour(c_white);
	gpu_set_blendmode(bm_normal);
}

/// draws the player with the palette colours sweeping up his sword (use INSTEAD of draw_self)
function fxRainbowSwordDraw(){
	shader_set(parryShader);   // draw through the sword shader (shaders/parryShader)

	// the shader needs to know where this frame sits on its texture page, so it can find the sword's pixels
	var _uvs = sprite_get_uvs(sprite_index, image_index);
	shader_set_uniform_f(u_uvs, _uvs[0], _uvs[1], _uvs[2], _uvs[3]);
	shader_set_uniform_f(u_sweep, sword_sweep);   // how far up the sword the colour band is (0 = bottom)
	shader_set_uniform_f(u_band, sword_band);   // how tall the band is
	shader_set_uniform_f(u_trail_len, sword_trail_len);   // how long the fading trail under it is
	shader_set_uniform_f(u_colours, sword_colours);   // how many palette colours are in the band at once
	shader_set_uniform_f(u_hue, sword_hue);   // which palette colour to start from
	shader_set_uniform_f(u_saturation, sword_saturation);   // how strong the colours are
	// the trail colour, as red, green and blue from 0 to 1
	shader_set_uniform_f(u_trail,
		colour_get_red(sword_trail_colour)   / 255,
		colour_get_green(sword_trail_colour) / 255,
		colour_get_blue(sword_trail_colour)  / 255);
	// the three palette colours the band uses
	sword_palette_set(u_pal0, sword_palette[0]);
	sword_palette_set(u_pal1, sword_palette[1]);
	sword_palette_set(u_pal2, sword_palette[2]);

	draw_self();   // draws him, with the shader colouring the sword
	shader_reset();   // back to normal drawing
}

/// hands one colour to the sword shader as red, green, blue from 0 to 1
function sword_palette_set(_uniform, _colour){
	// GameMaker colours store red, green and blue as 0-255, so each is divided by 255
	shader_set_uniform_f(_uniform,
		colour_get_red(_colour)   / 255,
		colour_get_green(_colour) / 255,
		colour_get_blue(_colour)  / 255);
}

/// moves the colour band up the sword - call every step while it's showing
/// (set sword_sweep = 0 and sword_hue = 0 when it starts so it begins at the bottom on the first colours)
function fxRainbowSwordStep(){
	sword_sweep += sword_sweep_speed;   // move the band up a little
	if (sword_sweep > 1 + sword_band + sword_trail_len) {   // it's gone past the top of the sword (plus its band and trail)
		sword_sweep = 0;   // start again at the bottom
		sword_hue = (sword_hue + sword_colours) mod array_length(sword_palette);   // next pass = the next colours in sword_palette
	}
}

/// he glows in the fx colour while charging, stronger as _charge goes 0 -> 1 (draw AFTER him)
function fxChargeGlowDraw(_charge){
	gpu_set_fog(true, tsunami_colour, 0, 0);   // fog turns everything drawn into one flat colour
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 0.6 * _charge);   // draw him again on top in that colour, more solid as the charge fills
	gpu_set_fog(false, c_white, 0, 0);   // fog off again
}

/// the ring that bursts outward (parry_shockwave_obj)
function fxShockwaveBurst(_colour, _radius, _max_radius){
	var _w = instance_create_depth(x, y, depth + 1, parry_shockwave_obj);   // make the ring object at his feet, just behind him
	_w.colour     = _colour;   // its colour
	_w.radius     = _radius;   // the size it starts at
	_w.max_radius = _max_radius;   // how big it grows before it vanishes
	return _w;   // hand it back in case the caller wants to change it
}
