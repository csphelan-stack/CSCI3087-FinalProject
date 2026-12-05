// main_character_hitbox_obj: the sword's hitbox, made by attackStatePlayer on the swing's hit frame.
// it lasts a few steps, hits each enemy it touches once, then destroys itself
damage = global.player_attack.damage;   // default damage (attackStatePlayer replaces it with player_damage or counter_damage)

knockback = main_character_Obj.knockback;   // how hard it knocks enemies (the player's knockback)

sprite_index = main_character_Obj.hitbox_obj_spr;


life = 8;   // steps before it disappears

image_alpha = 0.4;   // drawn faintly

owner = noone;   // the player who made it (attackStatePlayer sets it)

//was this swing a counter from a parry? (shows "Crit!" above the enemy)
is_crit = false;

//this list will track which enemies where hit
hit_list=[];

//Butterfly Effect: true = store the hit on the enemy instead of doing damage now (attackStatePlayer sets it)
bf_store = false;
