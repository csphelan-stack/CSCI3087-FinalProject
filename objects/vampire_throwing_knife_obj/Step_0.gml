


var _enemy = instance_place(x,y,Enemy_base_obj);   // the enemy it's touching right now (noone if none)




// the drain reached the player: heal him (without going over his max health), then remove the knife
if(end_of_draw){   // the drain has finished
			if(instance_exists(main_character_Obj)){   // the player exists
		if(main_character_Obj.hp <= main_character_Obj.total_hp - life_steal){   // healing won't go over his max health
		main_character_Obj.hp += life_steal;   // heal him
		}
	instance_destroy();   // the knife is done
	}
}

// once it has hit and the drain timer runs out, the drain is finished
if(health_steal_line_timer<=0 && has_hit_yet){   // drain over

	end_of_draw = true;   // heal next step (above)
}
else{
	end_of_draw = false;   // not finished yet
}
if(	health_steal_line_timer>0){   // the drain is flying
	health_steal_line_timer--;   // one step less
}

// stuck in an enemy: move with it
if(hit_enemy != noone){   // it has hit an enemy
	if(instance_exists(hit_enemy)){   // and the enemy still exists
	x = hit_enemy.x;   // stay on it (x)
	y =  hit_enemy.y - lerp(5,10,.1);   // a few pixels up (y)
	}
}



		// first touch of an enemy: stop, stick to it, start the drain and do the damage (only once)
		if(_enemy != noone && !has_hit_yet){   // touching an enemy and hasn't hit yet
			speed = 0;   // stop flying
			image_speed=0;   // stop animating
			hit_enemy = _enemy;   // remember which enemy
			has_hit_yet = true;   // it has hit now
			health_steal_line_timer = drain_fly_time;   // start the drain's flight back to the player


			_enemy.hp -= damage_vtk;   // the damage



			}



lifetime--;   // its life counts down

if(lifetime <=0 && end_of_draw){   // life's up and the drain is done:
	image_speed = 1;   // play the animation (Animation End removes it)

}

if(lifetime <=0 && !instance_exists(hit_enemy) && !instance_exists(_enemy)){   // life's up and it never stuck in anything:
	image_speed = 1;   // play the animation
	avert_this = true;   // mark that it missed, so Animation End removes it

}
