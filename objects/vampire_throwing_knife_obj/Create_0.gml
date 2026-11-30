// vampire_throwing_knife_obj: one of the Vampire Knives (sword_art_2 makes a fan of them and sets the real values).
// it flies until it hits an enemy, sticks in it, sends a life drain back to the player, then heals him and disappears
damage_vtk = 0;   // damage on hit
life_steal = 0;   // health given back
lifetime = 0;   // steps it lasts after it stops

hit_enemy=noone;   // the enemy it stuck in
has_hit_yet = false;   // true once it has hit something

end_of_draw = false;   // true when the drain has reached the player: heal and finish

health_steal_line_timer = 0;   // counts down while the drain flies to the player

facing = 0;   // (the knife's own facing; its flight uses direction instead)

sprite_index = vtk_1_spr;   // default sprite (sword_art_2 swaps in the straight or diagonal knife)
amount_of_knives =0;   // how many knives were in its throw

//opp_swing_dir_vtk = 0;

knife_location_x=x;   // (not used at the moment)
knife_location_y=y;   // (not used at the moment)

x_length=0;   // (not used at the moment)
y_length=0;   // (not used at the moment)

drain_fly_time = 40;   // steps the drain takes to fly from the enemy to you (60 = 1 second)

avert_this = false;   // true = it missed and is finishing its animation before it disappears
main_character_Obj.knife_throws_before_switching_back -=.2;   // each knife uses up a fifth of a throw (5 knives = 1 throw)

