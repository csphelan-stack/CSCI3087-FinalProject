// sword_art_3_script: Sword Art 3, run every step of the player's ATTACK state while it's the chosen sword art.
// When the swing reaches frame sa3_frame_spawn (and the cooldown is over) it holds the pose, creates a
// circle_push_obj and 8 flood_formation_obj waves (one every 45 degrees) carrying knockback_sa3, sa3_damage
// and sa3_stun_time. When the waves are done it ends his invulnerability and lets the animation carry on.
// Called from main_character_Obj Step (runs as the player); takes nothing in.
function sword_art_3_script(){


	if( !attack_sa3_hit_spawned && sa3_cooldown_time <= 0){   // this swing hasn't made its waves yet, and Flash Flood is off cooldown





		var dir4 = round(facing / 45) mod 8;   // 0-7 from where he faces (45 degree steps)

		opp_swing_dir_vtk = dir4*45;   // (stored, but Flash Flood doesn't use it)

		if(image_index >= sa3_frame_spawn && !flood_formation_finished){   // the swing reached its release frame and the last waves have finished



			attack_sa3_hit_spawned = true;   // only make the waves once


				image_index = 5;   // hold the swing on frame 5
				image_speed = 0;   // frozen while the waves spread



			_circle_push_obj = instance_create_depth(x,y,-1000,circle_push_obj);   // the circle that pushes enemies outward (circle_push_obj)
			for(var i =0;i<8;i++){   // 8 waves, one every 45 degrees
				var _dir = 0;   // the first wave's direction
				var _dir_change = 45;   // each next one turns 45 degrees
				var _ang =270;   // the wave sprite is drawn pointing down, so it starts turned 270 degrees
				var _ang_change =45;   // and turns 45 degrees each time too


				_flood_obj = instance_create_depth(x,y,-1000,flood_formation_obj);   // make the wave on him
				_flood_obj.image_angle  = (_ang + _ang_change *i) mod 360;   // turn the sprite to face its direction
				_flood_obj.image_index = 0;   // start its animation from the first frame
				_flood_obj.	image_speed = 1;   // at normal speed
				_flood_obj.direction = _dir + _dir_change * i;   // its direction (0, 45, 90 ... 315)
				_flood_obj.knockback = knockback_sa3;   // how hard it knocks enemies
				_flood_obj.damage = sa3_damage;   // its damage
				_flood_obj.stun_time = sa3_stun_time;   // its stun time


			}


			if(flood_formation_finished || !instance_exists(flood_formation_obj) || !instance_exists(circle_push_obj)){   // (only true if the waves are already gone)
							flood_formation_finished = false;   // reset for next time
			invuln = 0;   // no longer invulnerable
			image_speed =1;   // the swing animation carries on
			exit;
			}


		}



	}
	else if(flood_formation_finished || !instance_exists(flood_formation_obj) || !instance_exists(circle_push_obj)){   // waves made earlier: wait until they're done (or gone)

			flood_formation_finished = false;   // reset for next time
			invuln = 0;   // no longer invulnerable
			image_speed =1;   // the swing animation carries on to its end
			exit;
		}


}
