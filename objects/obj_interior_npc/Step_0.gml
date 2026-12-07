
 /*
    NPC INTERACTION SYSTEM

    Handles player interaction with the NPC, including dialogue,
    interaction cooldowns, and triggering the upgrade system.

    The player must be close enough and press E to interact.
    The first interaction starts the introductory dialogue and
    unlocks the upgrade event. Subsequent interactions display
    a short response instead.
 */


// Decrease the interaction cooldown until it reaches zero.
if (talk_cooldown > 0) talk_cooldown--;

// Run the parent object's Step event.
event_inherited();


// Only allow interaction if the required instances exist,
// no dialogue or upgrade screen is active, and the NPC is off cooldown.
if (instance_exists(main_character_Obj) && instance_exists(Dialogue_Obj) && talk_cooldown <= 0 && !Dialogue_Obj.dialogue_in_progress && !Dialogue_Obj.waiting_for_upgrade) {

    // Check whether the player is within interaction range and presses E.
    if (distance_to_object(main_character_Obj) <= 48 && keyboard_check_pressed(ord("E"))) {

        // FIRST INTERACTION: Display the introductory dialogue.
        if (!talked) {

            // Prevent the introductory dialogue from playing again.
            talked = true;

            Dialogue_Obj.start_dialogue(
                "Old Smith",
                [
                    "Well fought, warrior.",
                    "Your wounds are deep, but your spirit is stronger.",
                    "Let me help you grow stronger for what lies ahead."
                ],
                sprite_index,

                // After dialogue finishes, trigger the player's upgrade event
                // and tell the dialogue system to wait for the upgrade.
                function() {
                    main_character_Obj.event_go_upgrade = true;
                    Dialogue_Obj.waiting_for_upgrade = true;
                },

                portrait_crop
            );
        }

        // SUBSEQUENT INTERACTIONS: Display a repeat dialogue response.
        else {
            Dialogue_Obj.start_dialogue(
                "Old Smith",
                ["Come back on the next go 'round."],
                sprite_index,
                undefined,
                portrait_crop
            );
        }
    }
}
