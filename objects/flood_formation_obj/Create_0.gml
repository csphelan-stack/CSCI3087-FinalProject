


// flood_formation_obj: one of Flash Flood's 8 waves (sword_art_3_script makes them and sets their direction,
// knockback, damage and stun). the water moves outward inside its animation; when the animation ends it hits
// the enemy it's on and removes itself
hit_enemy=noone;   // (not used at the moment)
has_hit_yet = false;   // (not used at the moment)


sprite_index = wave_animation_spr;   // the wave animation

direction =0;   // set by sword_art_3_script
speed = 0;   // it doesn't move: the water moves inside the animation
knockback = 0;   // set by sword_art_3_script
damage = 0;   // set by sword_art_3_script
stun_time =0;   // set by sword_art_3_script
swept_away_time = 0;   // (not used at the moment)

attack_finished = false;   // (not used at the moment)
