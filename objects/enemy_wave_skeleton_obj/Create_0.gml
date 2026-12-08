event_inherited();

spawn_delay = 30;

wave_name = "Boneies";

wave_data = [
    [[enemy_skeleton_minion_obj, 4]],

    [[enemy_skeleton_minion_obj, 6],
     [enemy_skeleton_soldier_obj, 6]],

    [[enemy_skeleton_soldier_obj, 6],
     [enemy_lucifer_ancient_skeleton_obj, 2]],

    [[enemy_skeleton_soldier_obj, 6],
     [enemy_skeleton_king_obj, 2],
     [enemy_lucifer_skeleton_king_obj,2]],

    [[enemy_skeleton_soldier_obj, 6],
     [enemy_lucifer_ancient_skeleton_obj, 2]],


    [[enemy_skeleton_soldier_obj, 10]],

    [[enemy_skeleton_king_obj, 5]],

    [[enemy_lucifer_skeleton_king_obj,4]],

    // final wave: the boss
    [[enemy_boss_skeleton_obj, 1],
     [enemy_skeleton_soldier_obj, 6],
     [enemy_lucifer_necromancer_obj,4]]
];