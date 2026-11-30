// counts down its life, then removes itself
life-=1;   // one step less
if(life<=0){   // used up:
	instance_destroy();   // remove it
}

knockback = main_character_Obj.knockback;   // keep its knockback matching the player's (upgrades can change it)