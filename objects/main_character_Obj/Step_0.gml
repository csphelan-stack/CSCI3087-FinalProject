// out of hp: play the death animation, then restart (see playerHurtDeath)
if (hp <= 0 && state != PlayerState.DEAD){
	startDeath();
}






//may need to take out
//basically just destroys the enemy_wave_manager once all waves in that room have been completed
// and I checked it to persisstant on the wave manager object so that it stays like that in the room.
// (the wave manager isn't persistent any more. global.waves_complete is set to true by the wave manager
//  after its last wave, and back to false by the Create of the next room's wave manager.
//  interior_room_enter_obj's Step also destroys the wave manager once the waves are done, so this does the same job.)
if(global.waves_complete){
	if(instance_exists(enemy_wave_manager_obj)){
		instance_destroy(enemy_wave_manager_obj);
	}
}


// count every cooldown and timer down by 1 each step (each one stops at 0)
if(knife_throw_cooldown >0){   // time until the next knife throw
knife_throw_cooldown--;
}

if(cooldown_HOC >0){   // House of Cards cooldown
cooldown_HOC-=1;   // one step less
}

// hurt flinch counts down (attacking, dashing etc. cut it short)
if (hurt_timer > 0) {
	hurt_timer -= 1;
	if (state != PlayerState.NORMAL) {
		hurt_timer = 0;
	}
}

if(combo_timer_period >0){   // the window to press attack again for the second combo swing
	combo_timer_period-=1;   // one step less
}
if(combo_timer_period <=0){   // the window ran out:
	swung_dir = true;   // so the next swing starts the combo from its first swing
}
if(sa3_cooldown_time >0){   // Flash Flood cooldown
	sa3_cooldown_time--;   // one step less
}

if(attack_cooldown >0){   // delay before he can swing again
attack_cooldown-=1;   // one step less
}
if(	dash_double_wait_time>0){   // the window for the second dash of a double dash
	dash_double_wait_time-=1;   // one step less
}
if(dash_cooldown>0){   // dash cooldown
dash_cooldown-=1;   // one step less
}

if(throwing_knfe_cooldown>0){   // Vampire Knives cooldown (after they run out)
	throwing_knfe_cooldown-=1;   // one step less
}

// the short delays between pressing Shift and the weapon actually switching (-1 = not switching)
if(sae3_timer_to_weapon >=0){   // Flash Flood's switch delay
	sae3_timer_to_weapon--;	
}
if(sae2_timer_to_weapon >=0){   // the knives' switch delay
	sae2_timer_to_weapon--;	
}


// a switch delay just finished: flip that weapon on or off, then mark it as not switching
if(sae2_timer_to_weapon<=0 && sae2_timer_to_weapon !=-1){   // the knives' delay is done
	switch_weapon_to_vpk =!switch_weapon_to_vpk;   // throwing knives on / off
	sae2_timer_to_weapon = -1;   // not switching any more
}

if(sae3_timer_to_weapon<=0 && sae3_timer_to_weapon !=-1){   // Flash Flood's delay is done
	switch_weapon_to_sa3 =!switch_weapon_to_sa3;   // Flash Flood armed / not armed
	sae3_timer_to_weapon = -1;   // not switching any more
}



//this script chooses between the 3 sword arts.
if(flood_formation_unlock || health_steal_knives_unlocked || house_of_cards_unlock){
sword_arts_choose_script();
}




// invulnerability counts down (enemy hits are ignored while it's above 0, see Enemy_damage_applying)
if(invuln > 0){
invuln -= 1;
}

if(parry_cooldown>0){   // parry cooldown
parry_cooldown-=1;   // one step less
}

// (it waits while the Butterfly Effect is still going, so it only starts once the butterflies are sent)
if (special_cooldown > 0 && !global.gameIsPaused && !butterflyBusy()) {
	special_cooldown -= 1;
}

// Butterfly Effect: the 10 second window and the butterflies (runs whatever state he's in)
butterflyStep();

// Bladed Tsunami: the water droplets (keep moving after the tsunami so they can fall and fade)
tsunamiDropsStep();

// Dance of Dragons: the trail following his path (keeps running after the dance so it can shrink away)
danceTrailStep();

// the dragon companion: circles him while the Dance is equipped, follows him when he dances, bites enemies otherwise
dragonStep();

// guard meter refills while he isn't guarding
if (state != PlayerState.PARRY && !global.gameIsPaused) {
	parry_exhaust_timer = min(parry_exhaust_time, parry_exhaust_timer + parry_guard_regen);
}

if (block_flash > 0) {   // the white flash after blocking a hit fades out
	block_flash -= 1;   // one step less
}

// damage numbers above enemies count down and follow them
if (!global.gameIsPaused) {
	damagePopupsStep();
}

// knockback: slide him by the push (stopping at walls) and let it fade out
if (!global.gameIsPaused && (abs(push_x) > 0.1 || abs(push_y) > 0.1)) {
	move_and_collide(push_x, push_y, wall_obj);
	push_x *= push_friction;
	push_y *= push_friction;
}
else {   // barely moving: stop the push completely
	push_x = 0;   // no sideways push
	push_y = 0;   // no up/down push
}

///////////////////////////////////////////////////
//
//UPGRADE SYSTEM START: RN IT IS JUST A BUTTON PRESS NEEDS TO BE AN EVENT TRIGGER
//
//////////////////////////////////////////////////

////
//// DELETE BEFORE FINAL PRES
if(keyboard_check_pressed(global.temp_upgrade_btn)){
	event_go_upgrade = !event_go_upgrade;	
}


if(event_go_upgrade){   // the upgrade cards should be showing (Old Smith or the test key turned this on)
	//only make one (this runs every step)
	if(!instance_exists(Upgrade_system_obj)){
		instance_create_depth(x,y,-100,Upgrade_system_obj);

	}
}
else{   // the cards should NOT be showing:
	if(instance_exists(Upgrade_system_obj)){   // so if they're still up, remove the dealer
		instance_destroy(Upgrade_system_obj);   // remove the card dealer
		instance_destroy(upgrade_card_obj);   // and every card
	}
}




// run the code for whichever state he's in this step
switch (state){

	// walking around: movement, and starting attacks, dashes, parries and specials (Movement_MC_script)
	case PlayerState.NORMAL:
		applyMovement();
		break;
	// swinging: the knives, Flash Flood or a normal sword swing, depending on which is switched on
	case PlayerState.ATTACK:
			if(switch_weapon_to_vpk){
				sword_art_2();   // throwing knives (sword_art_2_script)
			}
			else if(switch_weapon_to_sa3){
				sword_art_3_script();   // Flash Flood (sword_art_3_script)
			}
			else{
				attackStatePlayer();   // a normal sword swing (attackState)
			}
		break;
	// dashing (dashStateMC)
	case PlayerState.DASH:
		dashStateMC();
		break;
	// guarding (parryState)
	case PlayerState.PARRY:
		parryStateMC();
		break;
	// guard broken: can't move or act (parryState)
	case PlayerState.STUNNED:
		stunStateMC();
		break;
	case PlayerState.SPECIAL:
		specialStateMC();   //runs whichever special is equipped
		break;
	// dead: the death animation, then the restart countdown (playerHurtDeath)
	case PlayerState.DEAD:
		deathStateMC();
		break;
}


var _moved = point_distance(x, y, xprevious, yprevious) > 0.5;
if (_moved) {
    footstep_timer -= 1;
    if (footstep_timer <= 0) {
        audio_play_sound(snd_footstep, 4, false);
        footstep_timer = 18;
    }
} else {
    audio_stop_sound(snd_footstep);
    footstep_timer = 0;
}