// Animation End: the wave has finished. knock back and damage the enemy it's touching, start Flash Flood's cooldown,
// then remove the push circle and this wave
var _enemy = instance_place(x,y,Enemy_base_obj);   // the enemy under the wave, if any

if(instance_exists(_enemy)){   // there is one

var _kb_dir = point_direction(self.x,self.y,_enemy.x,_enemy.y);   // direction from the wave to the enemy
_enemy.kb_x = lengthdir_x(knockback+10,_kb_dir);   // knockback (plus 10) (x)
_enemy.kb_y = lengthdir_y(knockback+10,_kb_dir);   // (y)

_enemy.hp -= damage;   // the damage
}

if(instance_exists(main_character_Obj)){   // the player exists
with(main_character_Obj){   // as the player:
	sa3_cooldown_time = sa3_cooldown_time_o;   // start Flash Flood's cooldown
	switch_weapon_to_sa3 =false;   // and disarm it until Shift is pressed again
}
}



instance_destroy(circle_push_obj);   // remove the push circle
instance_destroy();   // remove this wave
