// finished once the strike has landed (strike_frame 2) and the lightning has finished
// drawing (strike_frame goes past the number of targets)
if (strike_frame > max(2, number_of_targets_HOC)) {
	instance_destroy();
}

	// the strike lands on the one step when strike_frame reaches 2 (about a third of a second in)
	if(strike_frame == 2){   // strike_frame is exactly 2 this step
	target_drawn = true;   // hit now
	}
	else{
		target_drawn = false;   // not this step
	}
	
	

		for(var i =0; i<=number_of_targets_HOC-1;i++){   // each target

			if(instance_exists(targets[i])){   // still exists


				if(target_drawn){   // the strike lands this step:
					main_character_Obj.stun_min = true;   // tells the STUN state to use House of Cards' stun time (sa1_stun)
					targets[i].hp -= damage_HOC;   // the damage
					// and stun it. Inside with(), "other" is this House of Cards object
					with (targets[i]) {
						enemy_change_state(ENEMY_STATE.STUN);  // note: this is the every-step stun function; putting an enemy INTO the stun needs enemy_change_state(ENEMY_STATE.STUN)
					}
				}
			}
		}