// ============================================================
// HURT FLINCH + DEATH for the player
// ============================================================
// hurt: getting hit while walking around plays the hurt animation for hurt_flinch_time steps.
//       it's only a look - he can still move, and attacking/dashing/parrying cuts it short.
// death: when his hp hits 0 he plays the death animation, lies there for death_hold_time steps,
//        then the game goes to the death screen (rm_death)
// these run as the player.
// ============================================================

/// runs ONCE when an enemy's hit lands (called from Enemy_damage_applying)
function startHurtFlinch(){
	if (state != PlayerState.NORMAL) return;   // only flinch while walking around (attacks, dashes and so on aren't interrupted)

	hurt_timer = hurt_flinch_time;   // how long the flinch lasts
	sprite_index = hurt_spr[round(facing / 90) mod 4];   // the hurt sprite for his direction
	image_index = 0;   // start the flinch from its first frame
	image_speed = 1;   // at normal speed
}

/// runs ONCE when his hp hits 0
function startDeath(){
	// stop the looping sounds and the music, and play the death sound
	audio_stop_sound(snd_charge);   // the special's charge hum
	audio_stop_sound(snd_spin);   // the tsunami's whirl
	audio_stop_sound(snd_game_music);   // the music
	audio_play_sound(snd_death, 30, false);   // the death sound
	// no death animation: go straight to the death screen
	if (is_undefined(death_spr)) {
		room_goto(death_room);
		return;
	}

	state = PlayerState.DEAD;   // dead
	hurt_timer = 0;   // no flinch
	image_blend = c_white;   // in case he died mid-dash (the dash tints him gold)
	invuln = 999999;         // enemies can't keep hitting the body

	sprite_index = death_spr[round(facing / 90) mod 4];   // the death animation for his direction
	image_index = 0;   // from the first frame
	image_speed = 1;   // at normal speed

	death_hold_timer = -1;   // starts when the animation finishes (Animation End event)
}

/// runs EVERY step while dead
function deathStateMC(){
	kb_x = 0;
	kb_y = 0;

	// the animation is over and he's lying there: count down to the death screen
	if (death_hold_timer > 0) {
		death_hold_timer -= 1;
		if (death_hold_timer <= 0) {
			room_goto(death_room);
		}
	}
}