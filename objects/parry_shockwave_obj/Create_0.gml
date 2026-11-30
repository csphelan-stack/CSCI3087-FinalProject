// parry_shockwave_obj: the glowing ring that bursts outward from the player or an enemy.
// fxShockwaveBurst (bottom of special_attack_tsunami_script) makes it and then sets colour, radius and max_radius,
// so these are only the defaults. Step grows it, Draw draws it, and it destroys itself once it's full size.
radius     = 6;       //starting size
max_radius = 80;      //how far out it spreads
spread     = 0.15;    //how fast it spreads (bigger = faster)
thickness  = 3;       //how thick the ring line is
squash     = 0.4;     //how flat the ring is (1 = circle, 0.4 = lying on the ground)
colour     = c_aqua;  //the player sets this when he creates it
