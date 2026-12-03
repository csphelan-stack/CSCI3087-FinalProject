// the door is hidden and can't be used until every wave in this room has been beaten.
// the wave manager sets global.waves_complete to true after its last wave
// (and its Create sets it back to false in each room that has a wave manager).
// in a room with no wave manager it stays as it was in the last room.

// visible while the waves are done, hidden while they aren't.
// hidden = its Draw event doesn't run, so no door and no "Press D" prompt
visible = global.waves_complete;
solid = global.waves_complete;

if(global.waves_complete){

if(instance_exists(enemy_wave_manager_obj)){
	instance_destroy(enemy_wave_manager_obj);
}

	if(image_index < image_number-1 && sprite_index == descending_door){
		image_speed = 1;
	}
	else if (!door_was_pressed){
		
		image_index = 0;
		image_speed = 0;
		sprite_index =village_door_panel_opening_front_spr; 
		
		var _cam = view_camera[0];

		if (shake_time > 0) {
		    var _x = camera_get_view_x(_cam);
		    var _y = camera_get_view_y(_cam);

		    var _offset_x = random_range(-shake_mag, shake_mag);
		    var _offset_y = random_range(-shake_mag, shake_mag);

		    camera_set_view_pos(_cam, _x + _offset_x, _y + _offset_y);
		    shake_time--;
		}

	}	
	

	// D was pressed this step, and the player is within "radius" pixels of the door
	if(keyboard_check_pressed(door_open_button) && collision_circle(x,y,radius,main_character_Obj,false,false)){

		if(sprite_open){
			image_speed =1;            // start playing the opening animation
			door_was_pressed = true;   // so Animation End goes to the interior room when it finishes
		}
	}
	
		


	
}


