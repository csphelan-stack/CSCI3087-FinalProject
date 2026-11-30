// characterPause_script: characterPause_script() stops the player attacking and moving;
// characterUnPause_script() lets them again. Run on main_character_Obj; no arguments.
function characterPause_script(){

can_attack = false;   // can't swing
can_move=false;   // can't move



}
// lets the player attack and move again
function characterUnPause_script(){

can_attack = true;   // can swing again
can_move= true;   // can move again



}


// inside: walks slower (inside_movespd, set in the player's Create), can't attack, dash, parry or special,
// and global.safeInside hides his HUD (Draw GUI) and swaps the run for the walk animation (applyMovement)
function characterInside_script(){

// the player: no fighting indoors, and he walks slower
with(main_character_Obj){
can_attack = false;   // no swinging
can_dash = false;   // no dashing
can_parry = false;   // no parrying
can_special = false;   // no specials
movespd = inside_movespd;   // indoor walking speed

}

global.safeInside = true;   // hides the HUD and makes him walk instead of run


}
// back outside: called when he leaves the safe room
function characterOutside_script(){

// the player: fighting allowed again, normal speed
with(main_character_Obj){
can_attack = true;   // swinging allowed
can_dash = true;   // dashing allowed
can_parry = true;   // parrying allowed
can_special = true;   // specials allowed
movespd = fixedmovespd;   // normal running speed

}

global.safeInside = false;   // shows the HUD again, and he runs
}