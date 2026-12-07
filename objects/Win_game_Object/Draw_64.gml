// Only display the victory screen after all enemy waves have been completed.
if (global.waves_complete) {

    // Gradually increase the text size until it reaches the maximum value of 4.
    // This creates a simple growing animation for the victory message.
    if (size < 4) {
        size += 0.01;
    }

    // Display the main victory message using aqua text, centered at the specified position.
    draw_menu_text(400, 300, "DUNGEON CONQUERED!!!!!!!", c_aqua, size, fa_center);

    // Display the restart instructions beneath the victory message.
    draw_menu_text(400, 400, "R to Restart", c_aqua, size, fa_center);
}