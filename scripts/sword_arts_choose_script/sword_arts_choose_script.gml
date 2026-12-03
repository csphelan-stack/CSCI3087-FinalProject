/*
	This script is a very robust way to decide which sword art is being currently used
*/

// runs every step from the player's Step while he has any sword art: handles the 1 / 2 / 3 keys and runs the chosen one
function sword_arts_choose_script(){
	
	//there was a bug that when in the middle of a flood swing we could change states and it caused issues.
	//this doesnt allow us to switch until after we are done with a flood attack
	if(instance_exists(flood_formation_obj) && !flood_formation_finished){   // Flash Flood's waves are still out
		exit;   // so don't switch anything this step
	}
	//else normal process of switching Arts occurs
	else{

	//the choose timer makes it to where we have to wait a second before changing to another sword art
	if(choose_timer_sa >0){   // waiting after a switch
	choose_timer_sa--;   // count it down
	}
	
	//These next couple if's are the same for each art
	//If the sword art attack is unlocked and the key switch is pressed and the choose timer is not 
	// currently running then we switch the other sword arts to false and switch ours to wait_to_be_on
	// and then we start the choose_timer_sa.
	if(flood_formation_unlock && keyboard_check_pressed(sa3_on_btn)&& choose_timer_sa <=0){   // Flash Flood unlocked, its key (3) pressed, and not waiting
			switch_weapon_to_vpk=false;   // put the knives away
			
			hoc_on = false;   // House of Cards off
			vtk_on = false;   // knives off
			sa3_wait_till_on = true;   // Flash Flood turns on once the wait is over
			
			choose_timer_sa= choose_timer_sa_o;   // start the wait
	}
	
	if(health_steal_knives_unlocked && keyboard_check_pressed(sa2_on_btn)&& choose_timer_sa <=0){   // Vampire Knives unlocked, their key (2) pressed, and not waiting
			switch_weapon_to_sa3 = false;   // disarm Flash Flood
			
			
			hoc_on = false;   // House of Cards off
			flood_formation_on = false;   // Flash Flood off
		
			vtk_wait_till_on = true;   // the knives turn on once the wait is over
			choose_timer_sa= choose_timer_sa_o;   // start the wait
	}
	
	if(house_of_cards_unlock && keyboard_check_pressed(sa1_on_btn) && choose_timer_sa <=0){   // House of Cards unlocked, its key (1) pressed, and not waiting
			vtk_on = false;   // knives off
			flood_formation_on = false;   // Flash Flood off
			hoc_wait_till_on = true;   // House of Cards turns on once the wait is over
			switch_weapon_to_vpk=false;   // put the knives away
			switch_weapon_to_sa3 = false;   // disarm Flash Flood
			choose_timer_sa= choose_timer_sa_o;   // start the wait
	}
	
	
	//these 3 if's use the wait_till_on_variable and then once the choose timer is finished running turns the 
	// sword art on and makes the wait till on false;
		if(choose_timer_sa <= 0 && sa3_wait_till_on){   // the wait is over and Flash Flood was chosen
			flood_formation_on = true;   // Flash Flood on
			sa3_wait_till_on = false;   // not waiting any more
		}	
		else if(choose_timer_sa <= 0 && hoc_wait_till_on){   // House of Cards was chosen
			kill_counter_current = 0;
			hoc_on = true;   // House of Cards on
			hoc_wait_till_on = false;   // not waiting any more
		}		
		else if(choose_timer_sa <= 0 && vtk_wait_till_on){   // the knives were chosen
			vtk_on = true;   // knives on
			vtk_wait_till_on = false;   // not waiting any more
		}		
	
	
	//THIS IS A REDO OF AN OLD ATTACK CHANGE
	//NOW if a sword art is on currently either we run that sword arts script
	// or for vtk and flood we check eaches cooldown and whether the shift button was pressed. also for flood formation
	// we check whether the playerstate is not in ATTACK. this stops bugs from happening.
	// For both vtk and flood we then start eaches weapon timer which creates a small delay till the switch actually occurs
	// so it isnot instant
	if(hoc_on){   // House of Cards is on:
	house_of_cards();   // it strikes by itself once enough kills are made (house_of_cards script)
	}
	else if(vtk_on){   // the knives are on:
		//NEED TO ADD EITHER A COOLDOWN OR A KILL COUNT BEFORE ACTIVATION
		if(keyboard_check_pressed(global.weapon_change_btn) && throwing_knfe_cooldown<=0){   // Shift pressed and the knives aren't cooling down
			sae2_timer_to_weapon = 	sae2_timer_to_weapon_o;   // start the short delay before they switch (the player's Step does the switch)
		}
	}
	else if(flood_formation_on){   // Flash Flood is on:
			if(keyboard_check_pressed(global.weapon_change_btn) && sa3_cooldown_time <=0 && state != PlayerState.ATTACK){   // Shift pressed, off cooldown, and not mid-swing
				sae3_timer_to_weapon = 	sae3_timer_to_weapon_o;   // start the short delay before it arms
		}
	}
	
	}
	


}