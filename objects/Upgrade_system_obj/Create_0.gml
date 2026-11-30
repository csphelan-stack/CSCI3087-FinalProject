
//the point of the upgrade system is to change the main characters variables according
//to the upgrades that have been unlocked or allowed.
//only build the upgrade list the first time, so picks (upgrades_possible) aren't reset every time the cards open

audio_play_sound(snd_cards_open, 15, false);   // the card-dealing sound
if (!variable_global_exists("Character_Upgrades")) {   // the card list hasn't been made yet this run
	Upgrade_system_data();   // make it (Upgrade_system_data)
}

// count how many times the cards have been dealt (1 = first deal, 2 = second...)
// it's a global so it isn't lost when this object is destroyed after each deal
if (!variable_global_exists("upgrade_deals")) {
	global.upgrade_deals = 0;
}
global.upgrade_deals += 1;


special_round =3;   // the deal number that's the specials round



card_gap = 18;   //space between two cards (same spacing as before)
card_start_y =150;   // the y of the row of cards

multiple_size = 4;   // the cards are drawn 4 times their pixel size
card_height = 35 * multiple_size;   // card height: 35 px x 4
card_width = 23 *multiple_size;   // card width: 23 px x 4

card_border_sep = 0;   // (not used at the moment)

card_text_x = 100;   // the title's x
card_text_y= card_start_y - 100;   // the title's y: 100 px above the cards
text_sep = 15;   // (only used by a switched-off line in Draw GUI)
card_text = "    'Pick A Card Any Card' ";   // the title text
card_text_2 = "All Upgrades are Final";   // (not drawn at the moment)

text_colour = c_maroon;   // the title's colour


//shuffling the cards after getting it from the upgradeCheckPossibleFunction
available_upgrades = [];
available_upgrades = upgradeCheckPossible();
shuffled_upgrades = [];
shuffled_upgrades = array_shuffle(available_upgrades);

//special upgrades
special_available = [];
special_available = upgradeCheckSpecials();
shuffled_upgrades_special = [];
shuffled_upgrades_special = array_shuffle(special_available);

special_card_number = 3;   // how many specials are dealt in the specials round


card_number = irandom_range(3,5);   //whole number of cards
card_number = min(card_number, array_length(shuffled_upgrades));   //can't show more cards than there are upgrades left

//how many cards the player takes each time the cards come out
if(global.upgrade_deals == special_round){
picks_per_event = 1;
picks_left = min(picks_per_event, special_card_number);   //can't take more cards than were dealt
cards_left = special_card_number;  
}
else{
picks_per_event = 3;   // normal deals: take 3 cards
picks_left = min(picks_per_event, card_number);   //can't take more cards than were dealt
cards_left = card_number;   // cards still on the table
}
                       //cards still on the table


//the event goes "choose" -> "confirm" -> "burn" (or "back" to "choose" if you say No)
//after a burn, if there are picks left: "regroup" (the rest of the cards slide together) -> "choose" again
phase  = "choose";
chosen = noone;      //the card that was clicked
bg_alpha = 0;        //how dark the background is

//the big card in the middle (a whole-number multiple so the pixels stay sharp)
big_mult = 6;
big_w = 23 * big_mult;
big_h = 35 * big_mult;
big_x = floor((display_get_gui_width() - big_w) / 2);
big_y = 24;   // the big card's top

//Yes / No under the big card
btn_scale = 2;
prompt_y  = big_y + big_h + 12;
btn_y     = prompt_y + 36;
yes_x     = display_get_gui_width() / 2 - 80;
no_x      = display_get_gui_width() / 2 + 40;   // the No button's x
yes_hover = false;   // is the mouse on Yes?
no_hover  = false;   // is the mouse on No?


// centre the row on the screen: how wide all the cards + the gaps between them are together
var _row_w = card_number * card_width + (card_number - 1) * card_gap;
var _row_x = floor((display_get_gui_width() - _row_w) / 2);   // left edge of the first card

//on the third round of upgrades we get to pick one special upgrade
//after this they are never pickable again
if(global.upgrade_deals == special_round){
	for (var i = 0; i < special_card_number; i++) {
	var _c = instance_create_depth(0, 0, depth - 1, upgrade_card_obj);
	_c.upg    = shuffled_upgrades_special[i];
	_c.card_x = _row_x + i * (card_width + card_gap);   // each card is one card + one gap further right
	_c.card_y = card_start_y;   // on the row
	_c.card_w = card_width;   // normal card size (width)
	_c.card_h = card_height;   // (height)

	//remember its spot in the row so "No" can put it back
	_c.home_x = _c.card_x;
	_c.home_y = card_start_y;
	_c.home_w = card_width;
	_c.home_h = card_height;
}
	
}	//if not special then deal as normal
else{

// deal the cards: one card object per upgrade
for (var i = 0; i < card_number; i++) {
	var _c = instance_create_depth(0, 0, depth - 1, upgrade_card_obj);
	_c.upg    = shuffled_upgrades[i];
	_c.card_x = _row_x + i * (card_width + card_gap);   // each card is one card + one gap further right
	_c.card_y = card_start_y;   // on the row
	_c.card_w = card_width;   // normal card size (width)
	_c.card_h = card_height;   // (height)

	//remember its spot in the row so "No" can put it back
	_c.home_x = _c.card_x;
	_c.home_y = card_start_y;
	_c.home_w = card_width;
	_c.home_h = card_height;
}

}

//after a card is taken: works out new centred spots for the cards that are left
//(_skip = the burnt card, so it doesn't get a spot). they slide there in the "regroup" phase
regroup_row = function(_skip) {
	//the cards that are left, in left-to-right order
	var _cards = [];
	with (upgrade_card_obj) {
		if (id != _skip) array_push(_cards, id);
	}
	array_sort(_cards, function(_a, _b) { return _a.home_x - _b.home_x; });

	//same centring maths as the deal above
	var _n = array_length(_cards);
	var _row_w = _n * card_width + (_n - 1) * card_gap;
	var _row_x = floor((display_get_gui_width() - _row_w) / 2);

	for (var i = 0; i < _n; i++) {   // each card that's left
		_cards[i].home_x = _row_x + i * (card_width + card_gap);   // its new spot in the row
	}
}