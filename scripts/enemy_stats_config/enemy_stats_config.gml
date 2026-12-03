// enemy_stats_config: hit points and damage for every enemy, boss and enemy attack.
// Each enemy's Create event reads its values from global.enemy_stats, so balance
// enemies here. Runs once when the game starts; takes nothing in.
global.enemy_stats = {
    boss_cultist: { attack_damage: 20 },
    boss_orc: { attack_damage: 15 },
    boss_projectile: { damage: 2 },
    boss_skeleton: { attack_damage: 17 },
    enemy_base: { attack_damage: 4 },
    lucifer_ancient_skeleton: { hp: 150, attack_damage: 20 },
    lucifer_cultist: { hp: 15, attack_damage: 4 },
    lucifer_necromancer: { hp: 15, attack_damage: 7 },
    lucifer_skeleton_king: { hp: 90, attack_damage: 10 },
    lucifer_warrior: { hp: 20, attack_damage: 6},
    magic_circle: { damage: 2 },
    orc_beserker: { attack_damage: 5 },
    orc_grunt: { attack_damage: 4 },
    orc_warlord: { attack_damage: 8 },
    skeleton_cultist: { attack_damage: 5 },
    skeleton_king: { attack_damage: 8 },
    skeleton_minion: { attack_damage: 5 },
    skeleton_soldier: { attack_damage: 4 }
};
