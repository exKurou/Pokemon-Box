INSERT INTO Movimentos (nome_Movimentos, categoria_Movimentos, acuracia_Movimentos, power_point_Movimentos, power_Movimentos, efeito_Movimentos, Tipagem_id_Tipagem) VALUES
('Pound', 'Physical', 100, 35, 40, 'Pounds with a tail or leg.', 1), -- ID 1
('Karate Chop', 'Physical', 100, 25, 50, 'High critical-hit ratio.', 3), -- ID 2
('Double Slap', 'Physical', 85, 10, 15, 'Hits 2-5 times in one turn.', 1), -- ID 3
('Comet Punch', 'Physical', 85, 15, 18, 'Hits 2-5 times in one turn.', 1), -- ID 4
('Mega Punch', 'Physical', 85, 20, 80, 'A powerful punch.', 1), -- ID 5
('Pay Day', 'Physical', 100, 20, 40, 'Scatters coins to earn money.', 1), -- ID 6
('Fire Punch', 'Physical', 100, 15, 75, 'May burn the target (10%).', 2), -- ID 7
('Ice Punch', 'Physical', 100, 15, 75, 'May freeze the target (10%).', 12), -- ID 8
('Thunder Punch', 'Physical', 100, 15, 75, 'May paralyze the target (10%).', 8), -- ID 9
('Scratch', 'Physical', 100, 35, 40, 'Scratches with sharp claws.', 1), -- ID 10
('Vise Grip', 'Physical', 100, 30, 55, 'Grips with powerful pincers.', 1), -- ID 11
('Guillotine', 'Physical', 30, 5, NULL, 'One-hit KO move.', 1), -- ID 12
('Razor Wind', 'Special', 100, 10, 80, 'Charges turn 1, hits turn 2.', 1), -- ID 13
('Swords Dance', 'Status', NULL, 20, NULL, 'Sharply raises user Attack.', 1), -- ID 14
('Cut', 'Physical', 95, 30, 50, 'Cuts with claws or scythes.', 1), -- ID 15
('Gust', 'Special', 100, 35, 40, 'Hits Flying targets with double power.', 5), -- ID 16
('Wing Attack', 'Physical', 100, 35, 60, 'Strikes the target with wings.', 5), -- ID 17
('Whirlwind', 'Status', NULL, 20, NULL, 'Blows away the target to end battle.', 1), -- ID 18
('Fly', 'Physical', 95, 15, 90, 'Flies up turn 1, hits turn 2.', 5), -- ID 19
('Bind', 'Physical', 85, 20, 15, 'Traps and hurts target for 4-5 turns.', 1), -- ID 20
('Slam', 'Physical', 75, 20, 80, 'Slams the target with a tail.', 1), -- ID 21
('Vine Whip', 'Physical', 100, 25, 45, 'Strikes with slender vines.', 6), -- ID 22
('Stomp', 'Physical', 100, 20, 65, 'May make the target flinch.', 1), -- ID 23
('Double Kick', 'Physical', 100, 30, 30, 'Hits twice in one turn.', 3), -- ID 24
('Mega Kick', 'Physical', 75, 5, 120, 'A powerful kicking attack.', 1), -- ID 25
('Jump Kick', 'Physical', 95, 10, 100, 'User takes damage if it misses.', 3), -- ID 26
('Rolling Kick', 'Physical', 85, 15, 60, 'May make the target flinch.', 3), -- ID 27
('Sand Attack', 'Status', 100, 15, NULL, 'Lowers target accuracy.', 9), -- ID 28
('Headbutt', 'Physical', 100, 15, 70, 'May make the target flinch.', 1), -- ID 29
('Horn Attack', 'Physical', 100, 25, 65, 'Jabs with a sharp horn.', 1), -- ID 30
('Fury Attack', 'Physical', 85, 20, 15, 'Hits 2-5 times in one turn.', 1), -- ID 31
('Horn Drill', 'Physical', 30, 5, NULL, 'One-hit KO move.', 1), -- ID 32
('Tackle', 'Physical', 100, 35, 40, 'A physical charge attack.', 1), -- ID 33
('Body Slam', 'Physical', 100, 15, 85, 'May paralyze the target.', 1), -- ID 34
('Wrap', 'Physical', 90, 20, 15, 'Traps and hurts target for 4-5 turns.', 1), -- ID 35
('Take Down', 'Physical', 85, 20, 90, 'User takes recoil damage.', 1), -- ID 36
('Thrash', 'Physical', 100, 10, 120, 'User attacks 2-3 turns then confuses.', 1), -- ID 37
('Double-Edge', 'Physical', 100, 15, 120, 'User takes recoil damage.', 1), -- ID 38
('Tail Whip', 'Status', 100, 30, NULL, 'Lowers target Defense.', 1), -- ID 39
('Poison Sting', 'Physical', 100, 35, 15, 'May poison the target.', 7), -- ID 40
('Twineedle', 'Physical', 100, 20, 25, 'Hits twice. May poison.', 13), -- ID 41
('Pin Missile', 'Physical', 95, 20, 25, 'Hits 2-5 times in one turn.', 13), -- ID 42
('Leer', 'Status', 100, 30, NULL, 'Lowers target Defense.', 1), -- ID 43
('Bite', 'Physical', 100, 25, 60, 'May make the target flinch.', 16), -- ID 44
('Growl', 'Status', 100, 40, NULL, 'Lowers target Attack.', 1), -- ID 45
('Roar', 'Status', NULL, 20, NULL, 'Forces target to switch out.', 1), -- ID 46
('Sing', 'Status', 55, 15, NULL, 'Puts the target to sleep.', 1), -- ID 47
('Supersonic', 'Status', 55, 20, NULL, 'Confuses the target.', 1), -- ID 48
('Sonic Boom', 'Special', 90, 20, NULL, 'Always inflicts 20 HP damage.', 1), -- ID 49
('Disable', 'Status', 100, 20, NULL, 'Disables the targets last move.', 1), -- ID 50
('Acid', 'Special', 100, 30, 40, 'May lower target Special Defense.', 7), -- ID 51
('Ember', 'Special', 100, 25, 40, 'May burn the target.', 2), -- ID 52
('Flamethrower', 'Special', 100, 15, 90, 'May burn the target.', 2), -- ID 53
('Mist', 'Status', NULL, 30, NULL, 'Protects user stats from lowering.', 12), -- ID 54
('Water Gun', 'Special', 100, 25, 40, 'Squirts water to attack.', 4), -- ID 55
('Hydro Pump', 'Special', 80, 5, 110, 'A powerful water attack.', 4), -- ID 56
('Surf', 'Special', 100, 15, 90, 'Floods the field with a wave.', 4), -- ID 57
('Ice Beam', 'Special', 100, 10, 90, 'May freeze the target.', 12), -- ID 58
('Blizzard', 'Special', 70, 5, 110, 'May freeze the target.', 12), -- ID 59
('Psybeam', 'Special', 100, 20, 65, 'May confuse the target.', 10), -- ID 60
('Bubble Beam', 'Special', 100, 20, 65, 'May lower target Speed.', 4), -- ID 61
('Aurora Beam', 'Special', 100, 20, 65, 'May lower target Attack.', 12), -- ID 62
('Hyper Beam', 'Special', 90, 5, 150, 'User recharges next turn.', 1), -- ID 63
('Peck', 'Physical', 100, 35, 35, 'Jabs with a beak or horn.', 5), -- ID 64
('Drill Peck', 'Physical', 100, 20, 80, 'A corkscrewing beak attack.', 5), -- ID 65
('Submission', 'Physical', 80, 20, 80, 'User takes recoil damage.', 3), -- ID 66
('Low Kick', 'Physical', 100, 20, NULL, 'Damage depends on target weight.', 3), -- ID 67
('Counter', 'Physical', 100, 20, NULL, 'Retaliates physical hits with 2x power.', 3), -- ID 68
('Seismic Toss', 'Physical', 100, 20, NULL, 'Inflicts damage equal to level.', 3), -- ID 69
('Strength', 'Physical', 100, 15, 80, 'Builds enormous power.', 1), -- ID 70
('Absorb', 'Special', 100, 25, 20, 'Recovers half the damage dealt.', 6), -- ID 71
('Mega Drain', 'Special', 100, 15, 40, 'Recovers half the damage dealt.', 6), -- ID 72
('Leech Seed', 'Status', 90, 10, NULL, 'Steals HP from target each turn.', 6), -- ID 73
('Growth', 'Status', NULL, 20, NULL, 'Raises Attack and Special Attack.', 1), -- ID 74
('Razor Leaf', 'Physical', 95, 25, 55, 'High critical-hit ratio.', 6), -- ID 75
('Solar Beam', 'Special', 100, 10, 120, 'Charges turn 1, attacks turn 2.', 6), -- ID 76
('Poison Powder', 'Status', 75, 35, NULL, 'Poisons the target.', 7), -- ID 77
('Stun Spore', 'Status', 75, 30, NULL, 'Paralyzes the target.', 6), -- ID 78
('Sleep Powder', 'Status', 75, 15, NULL, 'Puts the target to sleep.', 6), -- ID 79
('Petal Dance', 'Special', 100, 10, 120, 'Attacks 2-3 turns then confuses.', 6), -- ID 80
('String Shot', 'Status', 95, 40, NULL, 'Lowers target Speed.', 13), -- ID 81
('Dragon Rage', 'Special', 100, 10, NULL, 'Always inflicts 40 HP damage.', 14), -- ID 82
('Fire Spin', 'Special', 85, 15, 35, 'Traps target in fire for 4-5 turns.', 2), -- ID 83
('Thunder Shock', 'Special', 100, 30, 40, 'May paralyze the target.', 8), -- ID 84
('Thunderbolt', 'Special', 100, 15, 90, 'May paralyze the target.', 8), -- ID 85
('Thunder Wave', 'Status', 90, 20, NULL, 'Paralyzes the target.', 8), -- ID 86
('Thunder', 'Special', 70, 10, 110, 'May paralyze the target.', 8), -- ID 87
('Rock Throw', 'Physical', 90, 15, 50, 'Throws a small rock.', 11), -- ID 88
('Earthquake', 'Physical', 100, 10, 100, 'Powerful ground-shaking strike.', 9), -- ID 89
('Fissure', 'Physical', 30, 5, NULL, 'One-hit KO move.', 9), -- ID 90
('Dig', 'Physical', 100, 10, 80, 'Digs underground turn 1, hits turn 2.', 9), -- ID 91
('Toxic', 'Status', 90, 10, NULL, 'Badly poisons the target.', 7), -- ID 92
('Confusion', 'Special', 100, 25, 50, 'May confuse the target.', 10), -- ID 93
('Psychic', 'Special', 100, 10, 90, 'May lower target Special Defense.', 10), -- ID 94
('Hypnosis', 'Status', 60, 20, NULL, 'Puts the target to sleep.', 10), -- ID 95
('Meditate', 'Status', NULL, 40, NULL, 'Raises user Attack.', 10), -- ID 96
('Agility', 'Status', NULL, 30, NULL, 'Sharply raises user Speed.', 10), -- ID 97
('Quick Attack', 'Physical', 100, 30, 40, 'Always strikes first.', 1), -- ID 98
('Rage', 'Physical', 100, 20, 20, 'Raises Attack if hit by target.', 1), -- ID 99
('Teleport', 'Status', NULL, 20, NULL, 'Allows user to flee battle.', 10); -- ID 100