// Upgrade_system_data: Upgrade_system_data() fills global.Character_Upgrades with every
// upgrade card. upgradeCheckPossible() and applyUpgrade(upgrade) are used by the upgrade
// dealer to pick cards and apply the chosen card's effects to the player.
function Upgrade_system_data(){

	global.Character_Upgrades = {   // every upgrade card, by name
		// Blade Honing: player_damage x 1.8. can be picked 4 times
		Damage_upgrade:   // this card's name in global.Character_Upgrades
		{

			name: "Blade Honing",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: "The blade is an extension of one's own body: This upgrade allows the adventurer to hone his skills and sharpen his blade",   // the text shown when the card is hovered
			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "player_damage", op: "mult"   , value: 1.8},   // player_damage x 1.8
			],
			spriteF: card_fantasy_sword_spr,   // the card's front picture
			indexF: 0,   // (which frame of it)
			spriteB: card_fantasy_back_spr,   // the card's back picture
			indexB: 3,   // (which frame of it)
			upgrades_possible: 4   // how many times it can be picked
		}
	,
		// Healing Orbs: total_hp x 1.4. can be picked 3 times
		health_upgrade:   // this card's name in global.Character_Upgrades
		{

			name: "Healing Orbs",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: "The collection of orbs is a mystical art passed down through generations: This upgrade allows the user to increase their natural health",   // the text shown when the card is hovered
			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "total_hp", op: "mult"   ,    value: 1.4 },   // total_hp x 1.4
			],
			spriteF: card_space_star_spr,   // the card's front picture
			indexF: 0,   // (which frame of it)
			spriteB: card_space_back_spr,   // the card's back picture
			indexB: 8,   // (which frame of it)
			upgrades_possible: 3   // how many times it can be picked

		}
	,
		// Shadows of a Promise: dash_unlock = true. can be picked 1 time
		dash_unlock:   // this card's name in global.Character_Upgrades
		{

			name: "Shadows of a Promise",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: $"The flooding of the world allowed the formation of a promise in the sky: Using the essence of a rainbow allows a user to teleport instantaneously leaving only a couple of fleeting shadows in their wake (Hit {global.dash_button} to dash)",   // the text shown when the card is hovered
			upgrades_possible: 1,   // how many times it can be picked
			spriteF: card_deco_feather_spr,   // the card's front picture
			indexF: 0,   // (which frame of it)
			spriteB: card_deco_back_spr,   // the card's back picture
			indexB: 6,   // (which frame of it)
			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "dash_unlock", op: "set"   ,    value: true },   // dash_unlock = true
			]

		}
		,
		// Luminescent Silhouette: dash_length x 1.8; dash_cooldown_t + 40; dash_ghost_count + 2. can be picked 1 time. only dealt once dash_unlock is true
		dash_upgrade:   // this card's name in global.Character_Upgrades
		{

			name: "Luminescent Silhouette",   // the title on the card
			special: false,   // a normal card (not a special)
			requires: "dash_unlock",   // only dealt once the player has this switched on (see upgradeCheckPossible)
			desc: "All things have a limit and all things hold a cost. This upgrade allows the user to dash further but less often",   // the text shown when the card is hovered
			    effects: [   // what picking it changes, one {stat, op, value} per line
		{ stat: "dash_length",   op: "mult"   ,  value: 1.8 },   // dash_length x 1.8
		{ stat: "dash_cooldown_t",op: "add"   , value: 40 },   // dash_cooldown_t + 40
		{stat: "dash_ghost_count", op: "add", value:2}   // dash_ghost_count + 2
		],
			spriteF: card_deco_feather_spr,   // the card's front picture
			//use 12 and 13 for any other dash upgrades
			indexF: 10,   // (which frame of it)
			spriteB:  card_deco_back_spr,   // the card's back picture
			indexB: 3,   // (which frame of it)
			upgrades_possible: 1   // how many times it can be picked
		}

,
				// Double Rainbow: dash_double_unlock = true; dash_ghost_count + 3. can be picked 1 time. only dealt once dash_unlock is true
				dash_upgrade_double:   // this card's name in global.Character_Upgrades
		{

			name: "Double Rainbow",   // the title on the card
			special: false,   // a normal card (not a special)
			requires: "dash_unlock",   // only dealt once the player has this switched on (see upgradeCheckPossible)
			desc: "Double rainbows are a sign of good fortune in many cultures: allows a second dash shortly following the first.",   // the text shown when the card is hovered
			    effects: [   // what picking it changes, one {stat, op, value} per line
		{ stat: "dash_double_unlock",   op: "set"   ,  value: true },   // dash_double_unlock = true
		{stat: "dash_ghost_count", op: "add", value:3}   // dash_ghost_count + 3
		],
			spriteF: card_deco_feather_spr,   // the card's front picture
			//use 12 and 13 for any other dash upgrades
			indexF: 11,   // (which frame of it)
			spriteB:  card_deco_back_spr,   // the card's back picture
			indexB: 4,   // (which frame of it)
			upgrades_possible: 1   // how many times it can be picked
		}


				,
		// Perfect Parry: perfect_p_unlocked = true. can be picked 1 time
		perfect_parry_unlock:   // this card's name in global.Character_Upgrades
		{

			name: "Perfect Parry",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: "To master an opponent one must first master themselves: This upgrade allows a quick attack after a successful 'perfect parry' is acheived",   // the text shown when the card is hovered
			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "perfect_p_unlocked", op: "set"   ,    value: true },   // perfect_p_unlocked = true
			],
			spriteF: card_fantasy_shield_spr,   // the card's front picture
			indexF: 0,   // (which frame of it)
			spriteB: card_fantasy_back_spr,   // the card's back picture
			indexB: 5,   // (which frame of it)
			upgrades_possible: 1   // how many times it can be picked

		}
		,
			// Protective Parry: parry_hit_cost x 0.8; parry_exhaust_time x 1.2. can be picked 3 times
			parry_upgrade:   // this card's name in global.Character_Upgrades
		{

			name: "Protective Parry",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: "True strength is used to protect: This upgrade allows a longer amount of 'parry time' and a greater amount of defense",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			//greater defense: blocked hits drain 20% less of the guard meter
			{ stat: "parry_hit_cost",     op: "mult"   , value: 0.8 },   // parry_hit_cost x 0.8
			//longer parry time: the guard meter is 20% bigger, so the guard can be held longer
			{ stat: "parry_exhaust_time", op: "mult"   , value: 1.2 },   // parry_exhaust_time x 1.2
			],
			spriteF: card_fantasy_shield_spr,   // the card's front picture
			indexF: 10,   // (which frame of it)
			spriteB: card_fantasy_back_spr,   // the card's back picture
			indexB: 4,   // (which frame of it)
			upgrades_possible : 3   // how many times it can be picked

		}

		//this should allow the unlocking of a string of combo attacks: once this is unlocked the chance of getting the othert attacks is higher.
,

			// Foundational Swordplay: foundational_swordplay_unlocked = true; normal_attack_speed + .3; attack_recoil = 1. can be picked 1 time
			combo_attack:   // this card's name in global.Character_Upgrades
		{

			name: "Foundational Swordplay",   // the title on the card
			special: false,   // a normal card (not a special)
			desc: "Letting a sword swing is one thing, but swinging your sword is another: This card unlocks the ability to combo attack, increases the attack speed of the player, and reduces player knockback significantly.",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			{ stat: "foundational_swordplay_unlocked",     op: "set"   , value: true},   // foundational_swordplay_unlocked = true
			{stat: "normal_attack_speed", op: "add", value:.3},   // normal_attack_speed + .3
			{stat: "attack_recoil", op: "set", value:1},   // attack_recoil = 1
			],
			spriteF: card_fantasy_sword_spr,   // the card's front picture
			indexF: 12,   // (which frame of it)
			spriteB: card_fantasy_back_spr,   // the card's back picture
			indexB: 0,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked

		}


		// these next upgrades all have to do with changing the attacks the the player does:
		,

			// Sword art 1st form: House of Cards: house_of_cards_unlock = true. can be picked 1 time. only dealt once foundational_swordplay_unlocked is true
			house_of_cards_attack:   // this card's name in global.Character_Upgrades
		{

			name: "Sword art 1st form: House of Cards",   // the title on the card
			special: false,   // a normal card (not a special)
			requires: "foundational_swordplay_unlocked",   // only dealt once the player has this switched on (see upgradeCheckPossible)
			desc: "When the bottom falls they all do: this sword ability activates after every 5 kills, and effects all enemies in a certain radius damaging and stunning all of them. Turn on this sword art by clicking 1.",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			{ stat: "house_of_cards_unlock",     op: "set"   , value: true },   // house_of_cards_unlock = true

			
			],
			spriteF: card_deco_building_spr,   // the card's front picture
			indexF: 12,   // (which frame of it)
			spriteB: card_deco_back_spr,   // the card's back picture
			indexB: 9,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked
			

		}

		,
					// Sword art 2nd form: Live Offering: health_steal_knives_unlocked = true. can be picked 1 time. only dealt once foundational_swordplay_unlocked is true
					life_steal_attack:   // this card's name in global.Character_Upgrades
		{

			name: "Sword art 2nd form: Live Offering",   // the title on the card
			special: false,   // a normal card (not a special)
			requires: "foundational_swordplay_unlocked",   // only dealt once the player has this switched on (see upgradeCheckPossible)
			desc: "The essence of another taken and given to you: clicking shift allows a user to change weapons to a set of throwing knives; these knives heal you and damage the enemy.Turn on this sword art by clicking 2.",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			// what picking this card changes:
			{ stat: "health_steal_knives_unlocked",     op: "set"   , value: true },   // health_steal_knives_unlocked = true

			],
			spriteF: vtk_card_spr,   // the card's front picture
			indexF: 0,   // (which frame of it)
			spriteB: card_fire_back_spr,   // the card's back picture
			indexB: 1,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked

		}


		,
					// Sword art 3rd Form: Flash Flood: flood_formation_unlock = true. can be picked 1 time. only dealt once foundational_swordplay_unlocked is true
					flood_attack:   // this card's name in global.Character_Upgrades
		{

			name: "Sword art 3rd Form: Flash Flood",   // the title on the card
			special: false,   // a normal card (not a special)
			requires: "foundational_swordplay_unlocked",   // only dealt once the player has this switched on (see upgradeCheckPossible)
			desc: "The ebs and flows of swordsmanship combined with the waves of the sea: this sword art allows the user to flood his surroundings on every 3rd attack stunning enemies and grouping them together.Turn on this sword art by clicking 3.",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			// what picking this card changes:
			{ stat: "flood_formation_unlock",     op: "set"   , value: true },   // flood_formation_unlock = true

			
			
			],
			spriteF: card_nautical_anchor_spr,   // the card's front picture
			indexF: 11,   // (which frame of it)
			spriteB: card_nautical_back_spr,   // the card's back picture
			indexB: 9,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked

		}



		//These next couple are the specials abilities
		//Only one can be used at a time and maybe we should make them all appear at once with only one being allowed to be picked
		//I also want these attacks to start off alright and then get increasingly better

				,
			// Bladed Tsunami: special_equipped = SpecialState.TSUNAMI. can be picked 1 time. a SPECIAL: only dealt in the specials round (deal 3)
			Special_attack_tsunami:   // this card's name in global.Character_Upgrades
		{

			name: "Bladed Tsunami",   // the title on the card
			special: true,   // a special: only dealt in the specials round
			desc: $"Usually spinning in a circle extremely fast makes one sick and with the addition of a sword things get hairy, but this special ability allows one to SPIN SPIN SPIN with all the grace of a trained proffessional: ability allows a user to spin attack for a certain amount of time with the added effect of pulling enemies closer (Hold {global.special_button} to activate attack)",   // the text shown when the card is hovered
			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "special_equipped", op: "set"   ,     value: SpecialState.TSUNAMI},   // special_equipped = SpecialState.TSUNAMI
			
				//{ stat: ,op:"set"  value: true},
			],
			spriteF: card_nautical_joker_spr,   // the card's front picture
			indexF: 2,   // (which frame of it)
			spriteB: card_nautical_back_spr,   // the card's back picture
			indexB: 6,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked

		}
		,
					// The Dance of Dragons: dance_of_dragons_unlock = true (the player has no variable called this, so applyUpgrade skips it); special_equipped = SpecialState.DANCE. can be picked 1 time. a SPECIAL: only dealt in the specials round (deal 3)
					special_dance_of_dragons_unlock:   // this card's name in global.Character_Upgrades
		{ //This attack should do the following: slow down time and the player should dash to each enemy
			//one by one giving us a second to click attack then to the next
			//once it has hit up to n enemies we will stop and all the attacks will register

			name: "The Dance of Dragons",   // the title on the card
			special: true,   // a special: only dealt in the specials round
			desc: $"It is considered a great honor to be able to dance with a dragon as the power it gives is monumentous: the user is allowed to 'dance' around to enemies and is given a second to attack each one until the final slam. After each attack the breath of a dragon lingers on each enemy (Hold {global.special_button} to activate attack).",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
			// what picking this card changes:
			{ stat: "dance_of_dragons_unlock", op:"set",value: true},   // dance_of_dragons_unlock = true (the player has no variable called this, so applyUpgrade skips it)
			{ stat: "special_equipped", op:"set",value:  SpecialState.DANCE},   // special_equipped = SpecialState.DANCE
			],
			spriteF: card_fantasy_sword_spr,   // the card's front picture
			indexF: 12,   // (which frame of it)
			spriteB: card_fantasy_back_spr,   // the card's back picture
			indexB: 3,   // (which frame of it)
			upgrades_possible : 1   // how many times it can be picked

		}
 ,
					// The Butterfly Effect: special_attack_butterfly_unlock = true (the player has no variable called this, so applyUpgrade skips it); special_equipped = SpecialState.BUTTERFLY. can be picked 1 time. a SPECIAL: only dealt in the specials round (deal 3)
					Special_attack_butterfly:   // this card's name in global.Character_Upgrades
		{

			name: "The Butterfly Effect",   // the title on the card
			special: true,   // a special: only dealt in the specials round
			desc: $"One small change compounds over time: once activated the player can 'tag' enemies once it rewinds the player can send butterflies to specified tagged enemies doing massive damage (Hold {global.special_button} to activate attack)",   // the text shown when the card is hovered

			effects: [   // what picking it changes, one {stat, op, value} per line
				{ stat: "special_attack_butterfly_unlock", op: "set",  value: true},   // special_attack_butterfly_unlock = true (the player has no variable called this, so applyUpgrade skips it)
				{ stat: "special_equipped", op:"set",value:  SpecialState.BUTTERFLY},   // special_equipped = SpecialState.BUTTERFLY
			],
			spriteF: card_forest_joker_spr,   // the card's front picture
			indexF: 1,   // (which frame of it)
			spriteB: card_forest_back_spr,   // the card's back picture
			indexB: 3,   // (which frame of it)
			upgrades_possible : 1,   // how many times it can be picked



		}


	}

}
//check if an upgrade can even happen
//if so it should be in the shuffle mix.

// upgradeCheckPossible(): returns the normal cards that can be dealt right now
function upgradeCheckPossible(){

	var _available = [];   // the cards that pass every check
	var _keys = struct_get_names(global.Character_Upgrades); // to get all current names from data set 0 restrictions
	var _player = instance_find(main_character_Obj, 0);   // to check what he's already unlocked

	for (var i = 0; i < array_length(_keys); i++) {   // check every card
		var _upg = global.Character_Upgrades[$ _keys[i]];   // this card

		// used up, or a special card.
		if (_upg.upgrades_possible < 1 || _upg.special) {
			continue;
		}

		// locked behind another upgrade? "requires" names the player variable that upgrade turns on.
		// if he doesn't have that variable yet, or it's still false, skip the card for now.
		// it shows up in later deals once he's picked the upgrade it needs.
		if (struct_exists(_upg, "requires")) {
			if (_player == noone
			|| !variable_instance_exists(_player, _upg.requires)
			|| !variable_instance_get(_player, _upg.requires)) {
				continue;   // not unlocked yet: skip it
			}
		}

		array_push(_available, _upg);   // it passed: it can be dealt
	}
	return _available;   // hand back the list
}

// applyUpgrade(card): changes the player's variables the way the card's effects say, then uses up one pick of the card
function applyUpgrade(_upg){

	var _inst = instance_find(main_character_Obj,0);   // the player
	if (_inst == noone) return;   // no player to upgrade

	for (var i = 0; i < array_length(_upg.effects); i++) {   // each effect on the card
		var _eff = _upg.effects[i];   // this effect: {stat, op, value}

		// skip stats the player doesn't have yet (reading a missing variable would crash)
		if (!variable_instance_exists(_inst, _eff.stat)) {
			continue;
		}

		var _current = variable_instance_get(_inst, _eff.stat);   // the variable's value now
		var _new = _current;   // starts as the same value

		switch (_eff.op) {   // work out the new value from op:
			case "mult": _new = _current * _eff.value; break;   // multiply
			case "add":  _new = _current + _eff.value; break;   // add
			case "sub":  _new = _current - _eff.value; break;   // subtract
			case "set":  _new = _eff.value;            break;   // replace
			default:
				break;   // unknown op: leave the stat unchanged
		}

		variable_instance_set(_inst, _eff.stat, _new);   // store the new value on the player

		// max health went up: give the player the extra health too, so the health bar stays full
		if (_eff.stat == "total_hp") {
			_inst.hp += _new - _current;
		}
	}

	// counter damage is worked out from player_damage (same as in the player's Create), so redo it
	_inst.counter_damage = round(_inst.player_damage * 1.5);

	_upg.upgrades_possible -= 1;   // one fewer pick of this card left


}
//basically copied the original check upgrades but changed it to only use the 3 special upgrades.
// this function will be called one time and we can only pick one special.
function upgradeCheckSpecials(){
	
var _available = [];   // the special cards that can still be picked
	var _keys = struct_get_names(global.Character_Upgrades); // to get all current names from data set 0 restrictions


	for (var i = 0; i < array_length(_keys); i++) {   // check every card
		var _upg = global.Character_Upgrades[$ _keys[i]];   // this card

		// used up, or not a special card.
		if (_upg.upgrades_possible < 1 || _upg.special == false) {
			continue;
		}

		array_push(_available, _upg);   // it can be dealt
	}
	return _available;   // hand back the list
}
