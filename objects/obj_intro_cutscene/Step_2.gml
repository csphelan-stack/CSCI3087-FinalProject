
/*
    NPC DIALOGUE CAMERA CONTROLLER

    Controls the cinematic dialogue sequence:
        0 = Initial delay and save camera position.
        1 = Pan camera toward NPC and start dialogue.
        2 = Hold camera during dialogue.
        3 = Return camera to original position.
        4 = Destroy controller when finished.

    Also disables player movement during the interaction.
*/


// Make sure all required instances still exist.
if (!instance_exists(main_character_Obj) || npc == noone || !instance_exists(Dialogue_Obj)) {
    instance_destroy();
    exit;
}


// Use a state machine to control each stage of the interaction.
switch (state) {

    // STATE 0: INITIALIZE CAMERA SEQUENCE
    case 0:

        // Prevent player movement during the interaction.
        main_character_Obj.can_move = false;

        // Wait before starting the camera transition.
        timer--;

        if (timer <= 0) {

            // Save the current camera position so we can return to it later.
            cur_x = camera_get_view_x(cam);
            cur_y = camera_get_view_y(cam);
            home_x = cur_x;
            home_y = cur_y;

            state = 1;
        }
        break;


    // STATE 1: PAN CAMERA TOWARD NPC
    case 1:

        // Calculate where the camera should move to focus on the NPC.
        var _t = get_cam_target(npc);

        // Smoothly move the camera toward the NPC using lerp.
        cur_x = lerp(cur_x, _t.x, pan_speed);
        cur_y = lerp(cur_y, _t.y, pan_speed);

        // Apply the new camera position.
        camera_set_view_pos(cam, cur_x, cur_y);

        // Check if the camera is close enough to its target.
        if (point_distance(cur_x, cur_y, _t.x, _t.y) < 2) {

            // Save the camera position to hold throughout dialogue.
            hold_x = _t.x;
            hold_y = _t.y;
            state = 2;

            // TEMP DEBUG: Check NPC sprite and portrait information.
            show_debug_message(npc.portrait_crop);
            show_debug_message(sprite_get_name(npc.sprite_index));

            // Start dialogue and pass the NPC's name, lines, sprite,
            // completion callback, and portrait crop.
            Dialogue_Obj.start_dialogue(
                "Old Smith",
                ["Ahh, the player. Come over and talk to me for a minute."],
                npc.sprite_index,

                // Called when dialogue finishes; begin the camera return.
                function() { main_character_Obj.can_move = false; state = 3; },

                npc.portrait_crop
            );
        }
        break;


    // STATE 2: HOLD CAMERA DURING DIALOGUE
    case 2:

        // Keep the camera focused on the NPC until dialogue finishes.
        camera_set_view_pos(cam, hold_x, hold_y);
        break;


    // STATE 3: RETURN CAMERA TO ORIGINAL POSITION
    case 3:

        // Smoothly move the camera back to its saved starting position.
        cur_x = lerp(cur_x, home_x, pan_speed);
        cur_y = lerp(cur_y, home_y, pan_speed);

        camera_set_view_pos(cam, cur_x, cur_y);

        // Once the camera reaches its original position, restore control.
        if (point_distance(cur_x, cur_y, home_x, home_y) < 2) {

            main_character_Obj.can_move = true;

            // Prevent the player from immediately talking to this NPC again.
            npc.talk_cooldown = 20;

            state = 4;
        }
        break;


    // STATE 4: CLEANUP
    case 4:

        // The interaction is finished, so destroy the controller.
        instance_destroy();
        break;
}
