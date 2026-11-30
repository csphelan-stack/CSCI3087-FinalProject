// Collision with an enemy: the sword's hitbox touched it
if(array_contains(hit_list,other.id)) exit;   // already hit this enemy with this swing: ignore it

if (other.state == ENEMY_STATE.DEAD) exit;   // it's dying: ignore it

array_push(hit_list,other.id);   // remember it, so it's only hit once per swing

if (bf_store) {   // during the Butterfly Effect's window
	// Butterfly Effect window: no damage now, the hit is saved and lands when the window ends (endButterfly)
	// each enemy can only be tagged once: the first hit is saved, any more do nothing
	if (other.bf_hits == 0) {   // not tagged yet
		other.bf_hits = 1;   // tag it (one stored hit)
		other.bf_stored = damage;   // store this swing's damage

		// tagged: a burst of little butterflies and a ring out of it
		var _tagged = other.id;   // the enemy (saved before the with() below)
		var _bx = other.x;   // its position (x)
		var _by = other.y - 14;   // (y, its middle)
		if (instance_exists(owner)) with (owner) {   // the player does the effects:
			butterflyPuff(_bx, _by, 6, 1, 3);   // little butterflies burst out
			var _col = butterflyColour();   // a random butterfly colour
			with (_tagged) fxShockwaveBurst(_col, 4, 26);   // a ring out of the enemy
		}
	}
} else {
	other.hp -= damage;   // a normal hit: take the damage now
}


		// knock the enemy away from the player
		var _kb_dir = point_direction(owner.x,owner.y,other.x,other.y);   // direction from the player to the enemy
		other.kb_x = lengthdir_x(knockback,_kb_dir);   // knockback (x)
		other.kb_y = lengthdir_y(knockback,_kb_dir);   // (y)

		// recoil: the swing pushes the player back too, the opposite way
	if (instance_exists(owner)) {
			owner.push_x = lengthdir_x(owner.attack_recoil, _kb_dir + 180);   // push the player back the opposite way (x)
			owner.push_y = lengthdir_y(owner.attack_recoil, _kb_dir + 180);   // (y)

			// damage number above the enemy (inside with(owner), "other" would be this hitbox, so grab them first)
			var _enemy = other.id;   // the enemy
			var _dmg = damage;   // the damage
			var _crit = is_crit;   // was it a counter (crit)?
			if (!bf_store) with (owner) damagePopupAdd(_enemy, _dmg, _crit);   // stored hits show as "x12" instead (butterfliesDraw)
	}



// the enemy flinches
with(other){

enemy_change_state(ENEMY_STATE.HURT);   // HURT: it stops and slides with the knockback

}