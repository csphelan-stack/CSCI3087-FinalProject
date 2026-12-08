// Set the victory screen timer to 30 seconds (60 frames per second).
// (it now starts counting once the words appear, after the cutscene)
timer = 60 * 30;

// Initialize the victory text at a very small size for its growing animation.
size = 0.1;

// Set the camera shake duration to 7 seconds.
shake_time = 60 * 7;

// Set the maximum random camera offset to 20 pixels in either direction.
shake_mag = 20;


// =====================================================
// END CUTSCENE (plays when the last wave is beaten, then the words appear)
// =====================================================
// The pictures are the frames of end_cutscene_spr, in order:
//   0 black, 1 the glowing door, 2 his back walking to the door,
//   3 further away, 4 stepping into the door.
// Add, remove or repaint frames in the sprite editor and the cutscene follows along.

frame_time = 2;      // SECONDS each picture stays on screen  <-- change this to speed it up / slow it down
fade_time  = 0.5;    // seconds each picture takes to fade in over the last one (0 = hard cut)

door_glow    = true; // the door's light gently pulses
glow_period  = 2.5;  // seconds for one pulse
door_x       = 0.5;  // where the door's light is on the screen (0 to 1 across)
door_y       = 0.5;  // (0 to 1 down)
glow_radius  = 70;   // size of the pulse, in the sprite's pixels

cutscene_frames  = sprite_get_number(end_cutscene_spr);   // how many pictures there are
cutscene_started = false;   // set true the moment the last wave is beaten
text_shown       = false;   // set true after the last picture: the words appear
cut_t            = 0;       // steps since the cutscene started (it stops counting while paused)
