if (global.gameIsPaused) exit;   // paused: do nothing

// refilling: the blood level rises over the cooldown
//if (!is_full) {
	//cooldown -= 1;
	//if (cooldown <= 0) {
		//cooldown = 0;
		//is_full = true;
	//}
//}
//image_index = is_full ? image_number - 1 : floor((1 - cooldown / cooldown_time) * (image_number - 1));
image_index = is_full ? image_number - 1 : 0;   // full, or empty for good

can_use = false;   // not usable unless the checks below pass
if (instance_exists(main_character_Obj)) {   // the player exists
	var _p = instance_nearest(x, y, main_character_Obj);   // the closest player

	// draw order: in front of the player when he's above it, behind him when he's below it
	depth = (_p.bbox_bottom > bbox_bottom) ? _p.depth + 1 : _p.depth - 1;

	var _near = distance_to_object(main_character_Obj) <= heal_radius;   // close enough? (the gap between their collision boxes)
	can_use = _near && is_full && _p.state != PlayerState.DEAD && _p.hp < _p.total_hp;   // usable if close, full, he's alive and he's hurt

	if (can_use && (auto_heal || keyboard_check_pressed(interact_key))) {   // walked up (auto) or pressed E
		_p.hp = _p.total_hp;   // full heal
		is_full = false;   // used up for good (the refill is switched off)
		//cooldown = cooldown_time;
		// audio_play_sound(snd_heal, 20, false);
	}
}