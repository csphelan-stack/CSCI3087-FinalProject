
// the player can't be hurt while the circle is out
main_character_Obj.invuln=max(main_character_Obj.invuln, 10);   // keep his invulnerability at 10 or more

if (radius < max_radius) {   // still growing
    radius += grow_speed;   // grow a little
} else {
    main_character_Obj.flood_formation_finished = true;   // full size: tell the player the waves are finished
    instance_destroy(); // Optional: destroy once it reaches max size
}


