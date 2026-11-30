// dashStateMC: the player's dash.
// startDashState() begins a dash (once, when the dash button is pressed).
// dashStateMC() moves the player a slice of the dash each step and stops at walls.
// Both run on main_character_Obj and take no arguments.
function startDashState(){

	dash_queued_double = false;   // forget any queued second dash
	// runs ONCE when the dash button (space) is pressed
	state = PlayerState.DASH;   // dashing now

	image_blend = dash_tint;   // tinted while dashing

	dash_dir = facing;   // dash the way he's facing

	// dash_dir is an angle, so snap it to 0 right, 1 up, 2 left, 3 down to pick the dash sprite
	sprite_index = dash_spr[round(dash_dir / 90) mod 4];
	image_index = 0;   // the first frame of the dash
	image_speed = 0;   // the code moves the frames instead (dashStateMC)

	dash_ghosts_made = 0;  // new dash, no shadows yet

	dash_timer = dash_time;  // how many steps the dash lasts
		  // lock the direction now so he can't steer mid-dash
	if(dash_double_counter == 0){
	dash_double_wait_time = dash_double_w_time_set;
	}


}
// runs EVERY step while dashing: moves him, leaves afterimages, then ends the dash (or waits for the second one)
function dashStateMC(){

	// a dash press during this dash is saved, so the second dash of a double dash starts by itself
	if(keyboard_check_pressed(global.dash_button)){
	dash_queued_double=true;   // queue the second dash
	}
	// don't move while paused (pausing shouldn't happen mid-fight, but just in case)
	if (global.gameIsPaused) return;

	var _elapsed = dash_time - dash_timer;   // steps since the dash started (0, 1, 2...)

	// remember where he is BEFORE this step's move
	var _prev_x = x;
	var _prev_y = y;

	// move a slice of the dash
	var _dash_spd = dash_length / dash_time;
	var _dx = lengthdir_x(_dash_spd, dash_dir);   // this step's move (x)
	var _dy = lengthdir_y(_dash_spd, dash_dir);   // (y)

	move_and_collide(_dx, _dy, wall_obj);   // move, stopping at walls

	// play the dash animation through over the dash, first frame to last (the shadows copy these frames)
	image_index = floor(_elapsed * (image_number - 1) / max(1, dash_time - 1));

	// ---- drop every shadow that's due during this step ----
	while (dash_ghosts_made < dash_ghost_count) {

		var _i = dash_ghosts_made;   // which shadow this is: 0, 1, 2...

		// when this shadow is due, in steps (can be a fraction, like 1.67)
		var _due = _i * dash_time / dash_ghost_count;
		if (_due >= _elapsed + 1) break;   // not due until a later step, stop for now

		// how far through this step it's due (0 = start of the step, 1 = end)
		var _f = _due - _elapsed;

		// place it that far between where he was and where he is now
		var _gx = lerp(_prev_x, x, _f);   // spread the afterimages evenly along this step's movement (x)
		var _gy = lerp(_prev_y, y, _f);   // (y)

		var _g = instance_create_depth(_gx, _gy, depth + 1, dash_afterimage_obj);   // an afterimage there, just behind him
		_g.sprite_index = sprite_index;   // same sprite
		_g.image_index  = image_index;   // same frame
		_g.image_xscale = image_xscale;   // same size and flip
		_g.image_yscale = image_yscale;   // (height)

		// opacity: spread evenly from first to last
		var _alpha = lerp(dash_ghost_alpha_first, dash_ghost_alpha_last, _i / max(1, dash_ghost_count - 1));
		_g.image_alpha = _alpha;
		_g.start_alpha = _alpha;

		// colour: next one in the list, wrapping round to the start if we run out
		_g.ghost_colour = dash_ghost_colour[_i mod array_length(dash_ghost_colour)];
		_g.fade_time    = dash_ghost_fade;

		// the step the LAST shadow gets dropped on
		var _last_step = floor((dash_ghost_count - 1) * dash_time / dash_ghost_count);
		// wait until the last one is out, then fade one by one: each shadow waits stagger steps longer than the one before
		_g.hold = (_last_step - _elapsed) + dash_ghost_hold + _i * dash_ghost_stagger;

		dash_ghosts_made += 1;   // count it
	}

	// count the dash down, and finish when time runs out
	dash_timer -= 1;

	//adds a second dash that needs to be down consecutively.
	if(!dash_double_unlock || dash_double_wait_time <=0){   // no double dash (not unlocked, or its window ran out):

		if (dash_timer <= 0) {   // the dash has finished:
			dash_cooldown = dash_cooldown_t;   // start the dash cooldown
			image_blend = c_white;   // untinted
			state = PlayerState.NORMAL;   // back to walking around
		}

	}
	else if (dash_timer <= 0 && dash_double_unlock){   // double dash unlocked and this dash just ended:
		dash_double_counter +=1;   // one dash done
		double_dash_wait_state();   // wait for (or start) the second dash
		return;
	}

}
//This entire function is just to allow the user to dash twice once it has been unlocked.
function double_dash_wait_state(){

	var _wants_dash_double = dash_queued_double || keyboard_check_pressed(global.dash_button);   // a dash was queued during the first dash, or is pressed now
	if(dash_unlock && _wants_dash_double && can_move && can_dash && dash_cooldown <=0 &&dash_double_counter == 1 && !global.gameIsPaused){   // allowed to dash, and only after the first dash
		audio_play_sound(snd_dash, 15, false);   // the dash sound
		startDashState();   // the second dash
		return;
	}
	else {


	state = PlayerState.NORMAL;   // no second dash yet: back to walking around
	image_blend = c_white;   // untinted


	if(dash_double_wait_time >0){   // still inside the double-dash window
		if(dash_double_counter >1 || dash_double_wait_time <= 0){   // both dashes used (or the window ran out)
			if (dash_timer <= 0) {   // and the dash has finished:
			dash_double_counter = 0;   // reset the dash count
			dash_cooldown = dash_cooldown_t;   // start the dash cooldown
			image_blend = c_white;   // untinted
			state = PlayerState.NORMAL;   // back to walking around
			}
		}

	}
	else{
			if (dash_timer <= 0) {   // window over and the dash has finished:
			dash_double_counter = 0;   // reset the dash count
			dash_cooldown = dash_cooldown_t;   // start the dash cooldown
			image_blend = c_white;   // untinted
			state = PlayerState.NORMAL;   // back to walking around
		}
	}
	}
}