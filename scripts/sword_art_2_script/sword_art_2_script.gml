//This entire method basically creates an instance for a throwing knife projectile
//then passies all information needed for it to function
//all variable are in the create
//and there are strict limits on everything.
//also there is a object it makes and that stores the sprite and takes in the variables given to make it functions
// need to add a better way to switch between

// runs every step of the ATTACK state while the knives are out: throws the fan of knives on the release frame,
// and puts the knives away when they run out or Shift is pressed
function sword_art_2(){



	if(image_index >= attack_vtk_hit_frame && knife_throw_cooldown<=0 && knife_throws_before_switching_back >0){   // the throw reached its release frame, the throw delay is over, and there are throws left

	var dir4 = round(facing / 90) mod 4;   // 0-3 from where he faces

	opp_swing_dir_vtk = dir4*90;   // the throw's direction, for the recoil push


	 var _start_angle = facing - ((amount_of_knives - 1) * original_space_between) / 2;   // the first knife's angle, so the fan is centred on where he faces

		for( var i=0;i< amount_of_knives;i++){   // one knife each time round
			var _knife = instance_create_depth(x,y,-100,vampire_throwing_knife_obj);   // make a knife at his position



			knife_throw_cooldown = knife_throw_cooldown_total;   // the delay before the next throw

			_knife.damage_vtk = damage_vtk;   // the knife's damage
			_knife.life_steal=life_steal;   // how much it heals
			_knife.lifetime=lifetime_vtk;   // how long it lasts after it stops
			_knife.speed=speed_vtk;   // how fast it flies
			_knife.amount_of_knives=amount_of_knives;   // how many knives are in this throw


			var _target_angle = _start_angle + (i * original_space_between);   // this knife's angle in the fan
			_knife.direction = (_target_angle + 360) mod 360;   // fly that way (kept between 0 and 360)
			_knife.image_angle = _knife.direction;   // point the sprite that way
			_knife.image_speed = 0;   // no animation while flying



			//decided to just go the simple route wasted some time trying to make it look better but it just looked
			//worse

			// pick the straight or the diagonal knife sprite and turn it to point the right way (this runs as the knife)
			with(_knife){

				var _dir = round(direction / 45) * 45;   // its direction, snapped to 45 degrees
			    if (_dir == 360) _dir = 0; // wrap 360 back to 0


			    switch (_dir) {   // the straight knife is drawn pointing up and the diagonal one up-right, so each is turned from there
			        case 0:   sprite_index = knife_projectiles_forward_spr;  image_angle  = -90; break;   // right: the straight knife, turned from up to right
			        case 45:  sprite_index = knife_projectiles_down_right_spr;image_angle  = 0; break;   // up-right: the diagonal knife as drawn
			        case 90:  sprite_index = knife_projectiles_forward_spr; image_angle  = 0;break;   // up: the straight knife as drawn
			        case 135: sprite_index = knife_projectiles_down_right_spr;image_angle  = 90; break;   // up-left: the diagonal knife turned 90
			        case 180: sprite_index = knife_projectiles_forward_spr; image_angle  = 90;break;   // left: the straight knife turned 90
			        case 225: sprite_index = knife_projectiles_down_right_spr; image_angle  = 180;break;   // down-left: the diagonal knife turned 180
			        case 270: sprite_index = knife_projectiles_forward_spr;image_angle  = 180; break;   // down: the straight knife turned 180
			        case 315: sprite_index = knife_projectiles_down_right_spr; image_angle  = 270;break;   // down-right: the diagonal knife turned 270
			    }

			}


		}

		// the throw pushes him back, away from the way he threw
		self.push_x = lengthdir_x(self.vtk_recoil, opp_swing_dir_vtk + 180);   // (x)
		self.push_y = lengthdir_y(self.vtk_recoil, opp_swing_dir_vtk + 180);   // (y)


	}
	else if (keyboard_check_pressed(global.weapon_change_btn)){   // Shift pressed while holding the knives:
		switch_weapon_to_vpk = false;   // put them away
		throwing_knfe_cooldown=throwing_knfe_cooldown_total   // and start the cooldown
	}
	else if(knife_throws_before_switching_back <=0){   // no throws left:
	//this is where we would switch back automatically
	knife_throws_before_switching_back = knife_throws_before_switching_back_o;   // refill the throws for next time
	switch_weapon_to_vpk = false;   // put the knives away
	throwing_knfe_cooldown=throwing_knfe_cooldown_total   // and start the cooldown
	}



}