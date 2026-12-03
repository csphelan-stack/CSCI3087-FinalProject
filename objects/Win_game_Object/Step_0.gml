
if(global.waves_complete){
	

		var _cam = view_camera[0];

		if (shake_time > 0) {
		    var _x = camera_get_view_x(_cam);
		    var _y = camera_get_view_y(_cam);

		    var _offset_x = random_range(-shake_mag, shake_mag);
		    var _offset_y = random_range(-shake_mag, shake_mag);

		    camera_set_view_pos(_cam, _x + _offset_x, _y + _offset_y);
		    shake_time--;
		}
	
	
	
	if(timer > 0 ){
		timer--;
	}
	
	if(timer <=0 || keyboard_check_pressed(ord("R"))){
		display_set_gui_size(768, 432);
		if(instance_exists(Room_controller_object)){
			instance_destroy(Room_controller_object);	
		}
				if(instance_exists(main_character_Obj)){
			instance_destroy(main_character_Obj);	
		}
		room_goto(start_room);
	}
	
	
}