// healing font object

heal_radius   = 12;        // how close the player must be (gap between hitboxes, in room pixels)
// heal_amount   = 1000; OBSOLETE
//cooldown_time = 600;       // steps until it refills (60 = 1 second); set to 10 secs rn
cooldown      = 0;   // only used by the refill code in Step, which is switched off for now

auto_heal     = false;     // true = heals on walking up, false = press the key
interact_key  = ord("E");   // the key to press to heal

image_speed = 0;           // the code picks the frame
is_full     = true;   // true = it still has blood in it (single use for now)
can_use     = false;   // true while the player is close enough and can be healed (Step sets it)