INSERT INTO Evolution (estagio_atual, proximo_estagio, evolution_method) VALUES
-- Linhas Iniciais (Kanto Starters)
(1, 2, 'Atingir o nível 16'),                                 -- Bulbasaur -> Ivysaur
(2, 3, 'Atingir o nível 32'),                                 -- Ivysaur -> Venusaur
(4, 5, 'Atingir o nível 16'),                                 -- Charmander -> Charmeleon
(5, 6, 'Atingir o nível 36'),                                 -- Charmeleon -> Charizard
(7, 8, 'Atingir o nível 16'),                                 -- Squirtle -> Wartortle
(8, 9, 'Atingir o nível 36'),                                 -- Wartortle -> Blastoise

-- Insetos Iniciais
(10, 11, 'Atingir o nível 7'),                                -- Caterpie -> Metapod
(11, 12, 'Atingir o nível 10'),                               -- Metapod -> Butterfree
(13, 14, 'Atingir o nível 7'),                                -- Weedle -> Kakuna
(14, 15, 'Atingir o nível 10'),                               -- Kakuna -> Beedrill

-- Pássaros e Roedores
(16, 17, 'Atingir o nível 18'),                               -- Pidgey -> Pidgeotto
(17, 18, 'Atingir o nível 36'),                               -- Pidgeotto -> Pidgeot
(19, 21, 'Atingir o nível 20'),                               -- Rattata -> Raticate
(20, 22, 'Atingir o nível 20 durante a noite'),               -- Rattata-AF -> Raticate-AF
(23, 24, 'Atingir o nível 20'),                               -- Spearow -> Fearow

-- Serpentes e Pikachu
(25, 26, 'Atingir o nível 22'),                               -- Ekans -> Arbok
(27, 28, 'Usar Thunder Stone'),                               -- Pikachu -> Raichu
(27, 29, 'Usar Thunder Stone na região de Alola'),            -- Pikachu -> Raichu-AF

-- Tatus e Linhas Nidoran
(30, 32, 'Atingir o nível 22'),                               -- Sandshrew -> Sandslash
(31, 33, 'Usar Ice Stone'),                                   -- Sandshrew-AF -> Sandslash-AF
(34, 35, 'Atingir o nível 16'),                               -- Nidoran Fêmea -> Nidorina
(35, 36, 'Usar Moon Stone'),                                  -- Nidorina -> Nidoqueen
(37, 38, 'Atingir o nível 16'),                               -- Nidoran Macho -> Nidorino
(38, 39, 'Usar Moon Stone'),                                  -- Nidorino -> Nidoking

-- Clefairy e Vulpix
(40, 41, 'Usar Moon Stone'),                                  -- Clefairy -> Clefable
(42, 44, 'Usar Fire Stone'),                                  -- Vulpix -> Ninetales
(43, 45, 'Usar Ice Stone'),                                   -- Vulpix-AF -> Ninetales-AF

-- Fadas e Morcegos
(46, 47, 'Usar Moon Stone'),                                  -- Jigglypuff -> Wigglytuff
(48, 49, 'Atingir o nível 22'),                               -- Zubat -> Golbat

-- Linha Oddish e Paras
(50, 51, 'Atingir o nível 21'),                               -- Oddish -> Gloom
(51, 52, 'Usar Leaf Stone'),                                  -- Gloom -> Vileplume
(53, 54, 'Atingir o nível 24'),                               -- Paras -> Parasect

-- Insetos e Toupeiras
(55, 56, 'Atingir o nível 31'),                               -- Venonat -> Venomoth
(57, 59, 'Atingir o nível 26'),                               -- Diglett -> Dugtrio
(58, 60, 'Atingir o nível 26'),                               -- Diglett-AF -> Dugtrio-AF

-- Gatos e Patos
(61, 64, 'Atingir o nível 28'),                               -- Meowth -> Persian
(62, 65, 'Subir de nível com alta amizade (Felicidade)'),     -- Meowth-AF -> Persian-AF
(66, 67, 'Atingir o nível 33'),                               -- Psyduck -> Golduck

-- Macacos e Cães
(68, 69, 'Atingir o nível 28'),                               -- Mankey -> Primeape
(70, 72, 'Usar Fire Stone'),                                  -- Growlithe -> Arcanine
(71, 73, 'Usar Fire Stone'),                                  -- Growlithe-HF -> Arcanine-HF

-- Sapos, Psíquicos e Lutadores
(74, 75, 'Atingir o nível 25'),                               -- Poliwag -> Poliwhirl
(75, 76, 'Usar Water Stone'),                                 -- Poliwhirl -> Poliwrath
(77, 78, 'Atingir o nível 16'),                               -- Abra -> Kadabra
(78, 79, 'Trocar (Trade) com outro jogador'),                 -- Kadabra -> Alakazam
(80, 81, 'Atingir o nível 28'),                               -- Machop -> Machoke
(81, 82, 'Trocar (Trade) com outro jogador'),                 -- Machoke -> Machamp

-- Plantas, Águas-Vivas e Pedras
(83, 84, 'Atingir o nível 21'),                               -- Bellsprout -> Weepinbell
(84, 85, 'Usar Leaf Stone'),                                  -- Weepinbell -> Victreebel
(86, 87, 'Atingir o nível 30'),                               -- Tentacool -> Tentacruel
(88, 90, 'Atingir o nível 25'),                               -- Geodude -> Graveler
(90, 92, 'Trocar (Trade) com outro jogador'),                 -- Graveler -> Golem
(89, 91, 'Atingir o nível 25'),                               -- Geodude-AF -> Graveler-AF
(91, 93, 'Trocar (Trade) com outro jogador'),                 -- Graveler-AF -> Golem-AF

-- Cavalos e Lentos
(94, 96, 'Atingir o nível 40'),                               -- Ponyta -> Rapidash
(95, 97, 'Atingir o nível 40'),                               -- Ponyta-GF -> Rapidash-GF
(98, 100, 'Atingir o nível 37'),                              -- Slowpoke -> Slowbro
(99, 101, 'Usar o item Galarica Cuff'),                       -- Slowpoke-GF -> Slowbro-GF

-- Magnéticos, Aves e Focas
(102, 103, 'Atingir o nível 30'),                             -- Magnemite -> Magneton
(106, 107, 'Atingir o nível 31'),                             -- Doduo -> Dodrio
(108, 109, 'Atingir o nível 34'),                             -- Seel -> Dewgong

-- Lodos e Ostras
(110, 112, 'Atingir o nível 38'),                             -- Grimer -> Muk
(111, 113, 'Atingir o nível 38'),                             -- Grimer-AF -> Muk-AF
(114, 115, 'Usar Water Stone'),                               -- Shellder -> Cloyster

-- Fantasmas e Hipnotizadores
(116, 117, 'Atingir o nível 25'),                             -- Gastly -> Haunter
(117, 118, 'Trocar (Trade) com outro jogador'),               -- Haunter -> Gengar
(120, 121, 'Atingir o nível 26'),                             -- Drowzee -> Hypno

-- Caranguejos, Esferas e Ovos
(122, 123, 'Atingir o nível 28'),                             -- Krabby -> Kingler
(124, 126, 'Atingir o nível 30'),                             -- Voltorb -> Electrode
(125, 127, 'Usar Leaf Stone'),                                -- Voltorb-HF -> Electrode-HF
(128, 129, 'Usar Leaf Stone'),                                -- Exeggcute -> Exeggutor
(128, 130, 'Usar Leaf Stone na região de Alola'),             -- Exeggcute -> Exeggutor-AF

-- Solitários e Gases
(131, 132, 'Atingir o nível 28'),                             -- Cubone -> Marowak
(131, 133, 'Atingir o nível 28 durante a noite em Alola'),    -- Cubone -> Marowak-AF
(137, 138, 'Atingir o nível 35'),                             -- Koffing -> Weezing
(137, 139, 'Atingir o nível 35 na região de Galar'),          -- Koffing -> Weezing-GF

-- Rinocerontes, Cavalos Marinhos e Peixes
(140, 141, 'Atingir o nível 42'),                             -- Rhyhorn -> Rhydon
(145, 146, 'Atingir o nível 32'),                             -- Horsea -> Seadra
(147, 148, 'Atingir o nível 33'),                             -- Goldeen -> Seaking
(149, 150, 'Usar Water Stone'),                               -- Staryu -> Starmie
(160, 161, 'Atingir o nível 20'),                             -- Magikarp -> Gyarados

-- Eeveelutions de Kanto
(164, 165, 'Usar Water Stone'),                               -- Eevee -> Vaporeon
(164, 166, 'Usar Thunder Stone'),                             -- Eevee -> Jolteon
(164, 167, 'Usar Fire Stone'),                                -- Eevee -> Flareon

-- Fósseis e Dragões
(169, 170, 'Atingir o nível 40'),                             -- Omanyte -> Omastar
(171, 172, 'Atingir o nível 40'),                             -- Kabuto -> Kabutops
(181, 182, 'Atingir o nível 30'),                             -- Dratini -> Dragonair
(182, 183, 'Atingir o nível 55');                             -- Dragonair -> Dragonite