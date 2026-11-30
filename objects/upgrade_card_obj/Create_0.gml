
was_owas_over = false;   // a mistyped leftover of was_over (nothing uses it): Step makes was_over itself on its first frame, to play the hover sound once per entry


// upgrade_card_obj: one card in the upgrade deal. Upgrade_system_obj makes it and sets upg (the card's data),
// its position and its size. it flips face up when hovered, and is clicked to be picked
upg = undefined;   // the card's data from global.Character_Upgrades (the dealer sets it)

card_x = 0;   // where it's drawn on the GUI (x)
card_y = 0;   // (y)
card_w = 92;   // its width
card_h = 140;   // its height

//this is what determines whether or not the card is face down or up 0 = down
flip = 0;

flip_spd = 0.08;   // how fast it flips
revealed = false;   // true once it's been hovered (it stays face up)
hovered = false;   // true while the mouse is on it

//where the card sits in the row (the dealer sets these, so "No" can put it back)
home_x = 0;
home_y = 0;
home_w = 92;
home_h = 140;

card_alpha = 0.9;   //see-through amount (the dealer fades the cards it didn't pick)

//burning: 0 = whole card, about 1.3 = all gone
burning = false;
burn = 0;
//each pixel column burns a bit ahead or behind the others so the edge looks ragged
burn_offset = array_create(23);
for (var i = 0; i < 23; i++) {
	burn_offset[i] = random(0.3);
}