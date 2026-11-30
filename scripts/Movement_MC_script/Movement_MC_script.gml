// Movement_MC_script: applyMovement() runs every step on main_character_Obj in the normal
// state. It reads input, starts attacks and dashes, moves the player and stops at wall_obj.
// No arguments.
function applyMovement(){

        // the short wait after the first dash of a double dash: the second dash may start here
        if(dash_double_counter == 1 && !global.gameIsPaused){   // waiting for the second dash
            double_dash_wait_state();   // starts it if dash is pressed (dashStateMC)
            if (state != PlayerState.NORMAL) return;   // it started: stop here this step
        }

       // attack pressed (and allowed, and not cooling down): start a swing
       if (keyboard_check_pressed(global.attack_button) && can_attack && attack_cooldown <= 0 && !global.gameIsPaused) {
       audio_play_sound(snd_sword, 20, false);   // the sword sound
       startAttackPlayer();   // start the swing (attackState)
        return;   // nothing else this step
    }

    // dash pressed (dash unlocked, allowed, off cooldown): start a dash
    if(dash_unlock && keyboard_check_pressed(global.dash_button) && can_move && can_dash && dash_cooldown <=0 && !global.gameIsPaused){
        audio_play_sound(snd_dash, 15, false);   // the dash sound
        startDashState();   // start the dash (dashStateMC)
        return;
    }

        // parry pressed (allowed, off cooldown): raise the guard
        if(keyboard_check_pressed(global.parry_button) && can_move && can_parry && parry_cooldown <=0 && !global.gameIsPaused){
        startParryState();   // start the parry (parryState)
        return;
    }

    // special: starts whichever special is equipped (see special_attack_tsunami_script)
    if(keyboard_check_pressed(global.special_button) && special_equipped != SpecialState.NONE && can_move && can_special && special_cooldown <= 0 && !global.gameIsPaused){
        startSpecial();
        return;
    }


// paused: stop him moving and freeze his animation
if(global.gameIsPaused){
    movespd = 0;   // no speed
    can_move = false;   // can't move
    // clear the last movement so x += kb_x below can't keep sliding him while paused
    kb_x = 0;
    kb_y = 0;
    image_speed = 0; // freeze the run animation too
    exit;
}
else{
// slower walk inside (global.safeInside is set by characterInside_script / characterOutside_script)
movespd = global.safeInside ? inside_movespd : fixedmovespd;
if (butterflyOn()) movespd *= butterfly_move_mult;   // Butterfly Effect: runs faster (butterfly_move_mult)
}



// read the movement keys and pick his sprite (note: this runs whenever the game isn't paused, even if can_move is false)
if (can_move || !global.gameIsPaused) {

    _hor = keyboard_check(global.right_button) - keyboard_check(global.left_button);   // -1 left, 1 right, 0 neither
    _ver = keyboard_check(global.down_button)  - keyboard_check(global.up_button);   // -1 up, 1 down, 0 neither


    moving = (_hor != 0) || (_ver != 0);   // true if any movement key is held

    if (moving) {   // a movement key is held
        // update facing only while moving so the player keeps their last direction when idle
        facing = point_direction(0, 0, _hor, _ver);
    }

    // snap facing to 4 directions: 0 = right, 1 = up, 2 = left, 3 = down
    var dir4 = round(facing / 90) mod 4;

    // assign sprites
    if (hurt_timer > 0) {
        // just got hit: show the hurt animation (he can still move, see playerHurtDeath)
        image_speed = 1;
        sprite_index = hurt_spr[dir4];
    } else if (moving && global.safeInside) {
        // inside he walks instead of running
        image_speed = 1;
        sprite_index = walk_spr[dir4];
    } else if (moving) {

        image_speed = 1.2;   // running animation speed
        if (butterflyOn()) image_speed *= butterfly_move_mult;   // Butterfly Effect: legs keep up with the faster run
        // run_spr / walk_spr / idle_spr are set in Create
        sprite_index = run_spr[dir4];
    } else {


        image_speed = 0.5;   // the idle animation plays slowly

        if(switch_weapon_to_vpk){   // holding the throwing knives
        //idle sprite for vampire knives
        sprite_index = idle_vtk_spr[dir4];
        }
        else{
        // there's an idle for every direction, so he keeps facing the way he last moved
        sprite_index = idle_spr[dir4];
        }
    }

    // apply movement (runs every step, so it drops to 0 when no keys are held)
    kb_x = _hor * movespd;   // speed sideways from the keys
    kb_y = _ver * movespd;   // speed up / down

    // diagonal movement would be faster, so cap the total speed at movespd
    var len = point_distance(0, 0, kb_x, kb_y);   // the total speed
    if (len > movespd) {
        kb_x = kb_x / len * movespd;   // scale both parts down to movespd
        kb_y = kb_y / len * movespd;   // (y)
    }
}

// --- horizontal ---
// would moving sideways put my hitbox inside a wall?
if (place_meeting(x + kb_x, y, wall_obj)) {
    // yes: creep forward 1 pixel at a time until I'm touching it
    while (!place_meeting(x + sign(kb_x), y, wall_obj)) {
        x += sign(kb_x);
    }
    kb_x = 0; // then stop moving sideways
}
x += kb_x;

// --- vertical --- (same idea, up/down)
if (place_meeting(x, y + kb_y, wall_obj)) {
    while (!place_meeting(x, y + sign(kb_y), wall_obj)) {
        y += sign(kb_y);
    }
    kb_y = 0;   // then stop moving up / down
}
y += kb_y;   // move up / down




}