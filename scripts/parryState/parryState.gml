// ============================================================
// PARRY: block + perfect parry
// ============================================================
// press parry  -> guard goes up straight away
// hit in the first parry_perfect_window steps -> PERFECT PARRY: no damage, enemy staggered, auto counter
// hit after that -> BLOCKED: no damage, but it drains the guard meter (parry_exhaust_timer)
// a hit that empties the meter -> GUARD BREAK: he takes the hit, gets stunned, long cooldown
// holding until the meter runs out -> EXHAUSTED: guard drops, long cooldown (he blinks first as a warning)
// letting go -> short recovery so you can't spam taps for perfect parries
// the meter refills on its own while he isn't guarding (see Step)
// ============================================================

// starts the guard (applyMovement calls it when the parry key is pressed)
function startParryState(){

	// runs ONCE when the parry button is pressed
	state = PlayerState.PARRY;   // guarding now

	parry_dir = facing;   // the direction he's guarding
	parry_dir4 = round(parry_dir/90) mod 4;   // as 0-3 (right, up, left, down) for the sprite

	parry_perfect_timer = parry_perfect_window;   // the perfect-parry window starts right now

	// guard straight up: the looping block animation, no charge-up
	sprite_index = parry_block_spr[parry_dir4];
	image_index = 0;
	image_speed = 0.8;   // plays a little slower than normal
}

// runs EVERY step while guarding (called from the player's Step)
function parryStateMC(){

	// let go of the parry key -> drop the guard, short recovery before the next parry
	if(!keyboard_check(global.parry_button)){
		parryEnd();
		parry_cooldown = parry_recover_time;
		return;
	}

	// the perfect-parry window counts down
	if(parry_perfect_timer > 0){
		parry_perfect_timer -= 1;   // one step less
	}

	// holding the guard drains the meter -> empty = exhausted: guard drops and the long cooldown starts
	// (Draw makes him blink for the last parry_blink_time steps as a warning)
	parry_exhaust_timer -= 1;
	if(parry_exhaust_timer <= 0){
		parry_exhaust_timer = 0;   // empty, not negative
		parryEnd();   // drop the guard
		parry_cooldown = parry_cooldown_t;   // the long cooldown
		return;
	}
}

/// drops the guard
function parryEnd(){
	state = PlayerState.NORMAL;
	parry_perfect_timer = 0;
}

/// hit inside the perfect window: knock the enemy back, stun them, and swing straight back at them
function parrySuccess(_attacker){

	parryEnd();   // drop the guard first

	// a good parry gives some guard back
	parry_exhaust_timer = min(parry_exhaust_time, parry_exhaust_timer + parry_perfect_refund);

	// white ring so you can see the parry landed
	var _w = instance_create_depth(x, y, depth + 1, parry_shockwave_obj);
	_w.colour     = c_white;
	_w.radius     = parry_circle_radius * 0.5;   // the ring starts at half the parry circle's size
	_w.max_radius = parry_circle_radius * 1.5;   // and grows to 1.5 times it

	if(instance_exists(_attacker)){   // the enemy that hit him is still there
		// turn to face whoever hit us so the counter swings at them
		facing = point_direction(x, y, _attacker.x, _attacker.y);

		with(_attacker){   // run the next part as the enemy
			// inside here we are the ENEMY, so the player's variables are other.something
			enemy_change_state(ENEMY_STATE.HURT);   // staggered
			state_timer = other.parry_stagger_time;   // stunned longer than a normal hit

			var _kb_dir = point_direction(other.x, other.y, x, y);   // knocked straight away from the player
			kb_x = lengthdir_x(knockback_power, _kb_dir);   // (x)
			kb_y = lengthdir_y(knockback_power, _kb_dir);   // (y)
		}
	}

	// the counter attack: swaps him straight from the guard into a swing
	startAttackPlayer(true);
}

/// hit while guarding, but too late for a perfect parry: no damage, guard meter pays for it
/// returns false if the hit emptied the meter (guard break - the caller lets the damage through)
function parryBlock(_damage, _attacker){

	parry_exhaust_timer -= _damage * parry_hit_cost;   // the hit drains the guard meter: damage x parry_hit_cost
	if(parry_exhaust_timer <= 0){   // the meter ran out:
		parry_exhaust_timer = 0;   // empty, not negative
		return false;   // tell the caller the guard broke (the hit lands)
	}

	audio_play_sound(snd_block, 25, false);   // the block sound


	block_flash = block_flash_time;   // a white flash on him

	// a small shove back from the blow
	if(instance_exists(_attacker)){
		var _kb_dir = point_direction(_attacker.x, _attacker.y, x, y);
		push_x = lengthdir_x(hit_knockback * 0.5, _kb_dir);   // pushed back half as far as a normal hit (x)
		push_y = lengthdir_y(hit_knockback * 0.5, _kb_dir);   // (y)
	}
	return true;   // blocked: no damage
}

/// the guard got smashed: he's stunned, and the parry goes on the long cooldown
function parryGuardBreak(){
	parryEnd();
	parry_cooldown = parry_cooldown_t;
	startStun();
}

/// runs ONCE when he gets stunned
function startStun(){
	state = PlayerState.STUNNED;
	//stun time can be decreased or increased but right now its linked to the player so it isnt based on the enemy
	stun_timer = stun_time;   // how long the stun lasts

	var dir4 = round(facing / 90) mod 4;   // 0-3 from where he faces
	sprite_index = hurt_spr[dir4];   // plays his hurt animation (Draw flashes him red too)
	image_index = 0;   // from the first frame
	image_speed = 1;   // at normal speed
}

/// runs EVERY step while stunned: can't move or act until the timer runs out
function stunStateMC(){
	stun_timer -= 1;
	if(stun_timer <= 0){
		state = PlayerState.NORMAL;
	}
}


