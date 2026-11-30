// Animation End: runs when his current animation reaches its last frame
if (state == PlayerState.ATTACK){   // a sword swing just finished
	var _wants_combo = combo_queued || keyboard_check(global.attack_button);   // attack was pressed during the swing, or is held down
	var _wants_dash = dash_queued || keyboard_check_pressed(global.dash_button);																		// double-clicked OR holding

	if (foundational_swordplay_unlocked && !swung_dir && !switch_weapon_to_vpk && _wants_combo) {   // combo unlocked, the next swing is the second one, no knives, and he wants it: swing again
		audio_play_sound(snd_sword, 20, false);   // the sword sound
	   startAttackPlayer();   // the second combo swing
	}
	else if(dash_unlock && _wants_dash && can_move && can_dash && dash_cooldown <=0 && !global.gameIsPaused){   // otherwise: dash was pressed during the swing (and he's allowed to dash), so dash straight away
		audio_play_sound(snd_dash, 15, false);   // the dash sound
		startDashState();   // start the dash
	}
	else{   // neither: the swing is over

		state = PlayerState.NORMAL;   // back to walking around
		attack_cooldown = attack_cooldown_time; //starts cooldown
		if (butterflyOn()) attack_cooldown /= butterfly_cd_mult;   // Butterfly Effect: next swing comes sooner
		attack_is_countered = false;  //the counter swing (if it was one) is over
	}
}

// death animation finished: lie still on the last frame and start the restart countdown (see playerHurtDeath)
if (state == PlayerState.DEAD && death_hold_timer < 0){
	image_speed = 0;
	image_index = image_number - 1;
	death_hold_timer = death_hold_time;
}

// Bladed Tsunami wind-up animation finished a hair before the charge timer: hold the guard pose
if (state == PlayerState.SPECIAL && special_equipped == SpecialState.TSUNAMI && !tsunami_charged
	&& sprite_index == parry_raise_spr[tsunami_dir4]){
	sprite_index = parry_block_spr[tsunami_dir4];   // switch to the looping block pose
	image_index = 0;   // from its first frame
	image_speed = 1;   // at normal speed
}
