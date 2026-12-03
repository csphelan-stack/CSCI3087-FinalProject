// attackState: the player's sword attack.
// startAttackPlayer() starts a swing (once, when the attack button is pressed).
// attackStatePlayer() runs every step of the swing and spawns the hitbox on the hit frame.
// Both run on main_character_Obj and take no arguments.
function attackStatePlayer(){

	// remember presses during the swing, so the next action starts as soon as it ends (Animation End reads these)
	if(keyboard_check_pressed(global.attack_button)){   // attack pressed during the swing
		combo_queued=true;   // queue the second combo swing

	}
	if(keyboard_check_pressed(global.dash_button)){   // dash pressed during the swing
		dash_queued=true;   // queue a dash
	}

	// has the swing reached the hit frame, and have we NOT made a hitbox yet this swing?
	if (image_index >= attack_hit_frame && !attack_hit_spawned) {

		attack_hit_spawned = true;  // only ever make one per swing

		// which way is he facing? snapped to the nearest 45 degrees (8 directions: 0, 45, 90 ... 315)
		var dir8 = round(facing / 45) mod 8;   // 0-7: which of 8 directions (45 degrees apart) he's facing

		var _dir = dir8 * 45;   // that direction as an angle

		//tracks the opposite of the swing direction so we can apply knockback
		opp_swing_dir =(dir8*45)+180 mod 360;

		// Butterfly Effect: a bigger hitbox that reaches further (1 = normal)
		var _range = butterflyOn() ? butterfly_range_mult : 1;

		// half the hitbox's size, so we can line up its EDGE instead of its centre
		var _half_w = sprite_get_width(main_character_hitbox_spr) / 2 * _range;
		var _half_h = sprite_get_height(main_character_hitbox_spr) / 2 * _range;

		// start at the peak of the swing, then step back toward him by half the box,
		// so the far edge of the box sits right on the peak
		// (the peaks are in sprite pixels, so they grow with his size)
		var _hx = x + attack_peak_x[dir8] * char_scale * _range - lengthdir_x(_half_w, _dir);   // the hitbox's x
		var _hy = y + attack_peak_y[dir8] * char_scale * _range - lengthdir_y(_half_h, _dir);   // and y

		var _hb = instance_create_layer(_hx, _hy, layer, main_character_hitbox_obj);   // make the hitbox on his layer
		_hb.image_xscale = _range;   // bigger during the Butterfly Effect (x)
		_hb.image_yscale = _range;   // (y)

		// counters (from a parry) hit harder than a normal swing
		_hb.damage = attack_is_countered ? counter_damage : player_damage;
		_hb.is_crit = attack_is_countered;   // counters show "Crit!" above the enemy they hit

		// Butterfly Effect: the hit is stored on the enemy instead of doing damage, and knocks back half as hard
		if (butterflyOn()) {
			_hb.bf_store = true;
			_hb.knockback *= butterfly_kb_mult;

			// and the swing shows as a big glowing butterfly instead of the hitbox square
			_hb.image_alpha = 0;
			butterflySlash(_hx, _hy, _range);
		}


		_hb.owner = id;   //telling the hitbox who made it
		}
}

// _counter = true when the swing comes from a successful parry (see parrySuccess), normal attacks leave it out
function startAttackPlayer(_counter = false){
	combo_queued=false;
	dash_queued = false;
	// runs ONCE when Z is pressed
	state = PlayerState.ATTACK;   // he's attacking now

	if(switch_weapon_to_vpk){   // the throwing knives are switched on

		var dir4 = round(facing / 90) mod 4;   // 0-7: which of 8 directions he faces

		sprite_index = sword_art_2_sprites[dir4];   // the throwing sprite for that direction
		image_index = 0;   // from the first frame
		image_speed = 1;   // at normal speed

		attack_vtk_hit_spawned = false;   // this throw hasn't released its knives yet
	}
	else if (switch_weapon_to_sa3 && sa3_cooldown_time <=0){   // Flash Flood is armed and off cooldown

		if(facing >0 && facing<=180){   // facing upward (between 0 and 180 degrees)
			sprite_index = sword_art_3_sprites[0];   // the up-facing Flash Flood swing
		}
		else{
			sprite_index = sword_art_3_sprites[1];   // the down-facing one
		}
		image_index = 0;   // from the first frame
		image_speed = 1;   // at normal speed


		attack_sa3_hit_spawned = false;   // this swing hasn't made its waves yet
	}
	else{
		// same direction math as the movement code: 0 = right, 1 = up, 2 = left, 3 = down
		var dir8 = round(facing / 45) mod 8;
		//this combo allows two closely followed attacks that go from right to a left attack
		// Want to expand on this attack and make it more fun to use.
		if(foundational_swordplay_unlocked){
			if(!swung_dir){
				sprite_index = attack_spr_other[dir8];
				image_speed = combo_attack_speed;

			}
			else {
				sprite_index = attack_spr[dir8];   // the first combo swing's sprite for his direction
				image_speed = normal_attack_speed;   // at the normal swing speed
			// play at the sprite's normal speed
			}
				swung_dir = !swung_dir;
				combo_timer_period = combo_timer_period_full;
		}
		//this else only exists for before the combo uprade is unlocked just one single attack
		else{
		sprite_index = attack_spr[dir8];
		image_speed = normal_attack_speed;
		// play at the sprite's normal speed
		}

		image_index = 0;   // start the swing from the first frame


		if (butterflyOn()) image_speed *= butterfly_attack_mult;   // Butterfly Effect: much faster swings

		attack_is_countered = _counter;   // reset every swing, so only the parry's swing is a counter


		attack_hit_spawned = false;  //new swing, so it hasn't made a hitbox yet
	}

}



// ============================================================
// DAMAGE COUNTER: the number above an enemy when you hit it
// ============================================================
// each enemy you hit gets one counter. keep hitting it and the number counts up your total,
// every hit makes it hop up and drop straight back. stop for dmg_combo_time steps and it
// drops down out of sight while it fades. counters (crits) add a red "Crit!" on top.
// these run as the player: the hitbox calls damagePopupAdd, Step calls damagePopupsStep,
// Draw GUI calls damagePopupsDraw (drawn on the GUI so the pixel font stays crisp and on top)
// ============================================================

/// a sword hit just did _damage to _enemy
function damagePopupAdd(_enemy, _damage, _crit){

	// already counting on this enemy? add to it and make it hop again
	for (var i = 0; i < array_length(dmg_popups); i++) {
		var _p = dmg_popups[i];
		if (_p.target == _enemy) {
			_p.total += _damage;   // add this hit's damage to its counter
			_p.life = dmg_combo_time;   // and keep it up longer
			_p.vy = -dmg_hop_speed;   // hop again
			if (_crit) _p.crit = dmg_crit_time;   // a crit shows Crit! for a while
			return;
		}
	}

	// first hit: start a new counter
	array_push(dmg_popups, {
		target: _enemy,   // which enemy it's for
		x: _enemy.bbox_left,                 // top-left corner of the enemy's hitbox
		y: _enemy.bbox_top,   // (y)
		total: _damage,   // the damage so far
		life: dmg_combo_time,                // counts down, resets on every hit
		oy: 0,                               // hop height (room pixels, negative = up)
		vy: -dmg_hop_speed,                  // hop speed: starts going up, gravity pulls it back
		crit: _crit ? dmg_crit_time : 0,     // how long "Crit!" stays up
	});
}

/// every step: follow the enemies, count down, remove finished counters
function damagePopupsStep(){
	for (var i = array_length(dmg_popups) - 1; i >= 0; i--) {
		var _p = dmg_popups[i];

		// stays at the top-left of the enemy's hitbox, beside their head (if it died, it stays where it last was)
		if (instance_exists(_p.target)) {
			_p.x = _p.target.bbox_left;
			_p.y = _p.target.bbox_top;
		}

		// the hop: up fast, gravity drops it straight back to where it sits
		if (_p.vy != 0 || _p.oy < 0) {
			_p.oy += _p.vy;   // move by the hop speed
			_p.vy += dmg_hop_gravity;   // gravity pulls it back down
			if (_p.oy >= 0) {   // back where it sits:
				_p.oy = 0;   // stop there
				_p.vy = 0;   // and stop moving
			}
		}

		_p.life -= 1;   // one step less to show
		if (_p.crit > 0) _p.crit -= 1;   // Crit! counts down too

		if (_p.life <= 0) array_delete(dmg_popups, i, 1);   // finished: remove it
	}
}

/// Draw GUI: turns each counter's room position into a GUI position and draws it
function damagePopupsDraw(){
	var _cam = view_camera[0];   // the camera
	var _cx = camera_get_view_x(_cam);   // its left edge in the room
	var _cy = camera_get_view_y(_cam);   // its top edge
	var _sx = display_get_gui_width()  / camera_get_view_width(_cam);   // GUI pixels per room pixel, across
	var _sy = display_get_gui_height() / camera_get_view_height(_cam);   // and down

	for (var i = 0; i < array_length(dmg_popups); i++) {   // each counter
		var _p = dmg_popups[i];   // this counter

		var _fade = min(1, _p.life / dmg_fade_time);      // fades out at the end
		var _fall = (1 - _fade) * dmg_fall;               // and drops down fast while it fades
		var _gx = (_p.x - 2 - _cx) * _sx;                 // just left of the hitbox's left edge
		var _gy = (_p.y + 3 + _p.oy + _fall - _cy) * _sy; // level with the top of their head, plus the hop

		// right-aligned, so the text sits to the LEFT of the head and grows leftward as the number gets bigger
		draw_set_alpha(_fade);
		if (_p.crit > 0) {
			draw_menu_text(_gx, _gy, string(round(_p.total)), c_red, dmg_text_scale, fa_right);
			draw_menu_text(_gx, _gy - 11 * dmg_text_scale, "Crit!", c_red, dmg_text_scale, fa_right);   // with Crit! above it
		}
		else {
			draw_menu_text(_gx, _gy, string(round(_p.total)), c_white, dmg_text_scale, fa_right);   // the number in white
		}
		draw_set_alpha(1);   // put the alpha back
	}
}

