if (instance_exists(main_character_Obj)) {

    var cam = view_camera[0];

    // Get the camera's view dimensions so the character can be centered on screen.
    var vw = camera_get_view_width(cam);
    var vh = camera_get_view_height(cam);

    // Get the character's sprite dimensions and origin to calculate its visual center.
    var spr = main_character_Obj.sprite_index;
    var origin_y = sprite_get_yoffset(spr);
    var spr_h = sprite_get_height(spr);

    // Calculate the center of the character's visible sprite.
    // This accounts for the sprite origin and vertical scaling.
    var visual_center_y = main_character_Obj.y + (spr_h * 0.5 - origin_y) * main_character_Obj.image_yscale;

    // Set the camera's target position to keep the character centered in the view.
    var target_x = main_character_Obj.x - vw * 0.5;
    var target_y = visual_center_y - vh * 0.5;

    // Check if the character has a different camera target assigned.
    // This allows the camera to temporarily focus on another instance, such as an enemy.
    var focus = main_character_Obj.cam_target;
    if (instance_exists(focus)) {
        target_x = focus.x - vw * 0.5;
        target_y = focus.y - 20 - vh * 0.5;
    }

    // Get the camera's current position and gradually move it toward the target.
    // The lerp value controls how quickly the camera catches up to its target.
    var cx = camera_get_view_x(cam);
    var cy = camera_get_view_y(cam);

    camera_set_view_pos(cam, lerp(cx, target_x, 0.12), lerp(cy, target_y, 0.12));

    // Run the appropriate character behavior script depending on the current room.
    if (room == interior_room) {
        characterInside_script();
    } else {
        characterOutside_script();
    }
}