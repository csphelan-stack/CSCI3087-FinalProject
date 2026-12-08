// tells the enemy where it should move for current frame
function enemy_walk_to(_tx, _ty, _spd){
    // Check whether the enemy is already close enough to the destination.
    if (point_distance(x, y, _tx, _ty) <= _spd){
        return true;
    }

    // Calculate the direction toward the destination.
    move_dir = point_direction(x, y, _tx, _ty);

    // Set the movement speed for this frame.
    move_spd = _spd;

    // The destination has not been reached yet.
    return false;
}

function enemy_update_velocity(){
    // Normal movement is disabled during the hurt state.
    if (state != ENEMY_STATE.HURT){
        // Calculate horizontal movement.
        kb_x = lengthdir_x(move_spd, move_dir);

        // Calculate vertical movement.
        kb_y = lengthdir_y(move_spd, move_dir);

        // If the enemy is actually moving...
        if (move_spd > 0){
            // Face the direction in which the enemy is moving.
            facing = move_dir;
        }
    }
}

function enemy_apply_movement(){



    // calculate next X position.=
    var _next_x = x + kb_x;

    // check for wall
   if (!place_meeting(_next_x, y, wall_obj)){
        // move horizontally
        x = _next_x;
  }



    // calculate next Y position
    var _next_y = y + kb_y;

        // ---- keep enemies from standing inside each other ----
    if (state != ENEMY_STATE.DEAD){
        var _list = ds_list_create();
        var _n = collision_circle_list(x, y, body_radius + 40, Enemy_base_obj, false, true, _list, false);

        for (var i = 0; i < _n; i++){
            var _o = _list[| i];
            if (_o.state == ENEMY_STATE.DEAD) continue;

            var _min  = body_radius + _o.body_radius;
            var _dist = point_distance(x, y, _o.x, _o.y);

            if (_dist < _min){
                var _dir  = (_dist > 0.1) ? point_direction(_o.x, _o.y, x, y) : irandom(359);
                var _push = (_min - _dist) * 0.25;     // a fraction each frame, so they slide apart smoothly
                if (boss_enabled) _push *= 0.25;       // a boss is hard to shove

                var _px = x + lengthdir_x(_push, _dir);
                var _py = y + lengthdir_y(_push, _dir);

                if (!place_meeting(_px, y, wall_obj)) x = _px;
                if (!place_meeting(x, _py, wall_obj)) y = _py;
            }
        }

        ds_list_destroy(_list);
    }
    // check for wall
    if (!place_meeting(x, _next_y, wall_obj)){
        // move vertically
        y = _next_y;
    }

	
}

