-- Tabelas independentes
SOURCE 04_categoria_pov.sql;
SOURCE 05_ability_pov.sql;
SOURCE 11_pokeball_pov.sql;

-- Tabelas dependentes
SOURCE 08_moves_pov.sql;
SOURCE 09_especies_pov.sql;
SOURCE 15_evolution_pov.sql;

-- Tabelas de relacionamento N:M
SOURCE Especie_has_Tipagem_pov.sql;
SOURCE Especie_has_Egg_Group_pov.sql;
SOURCE Especie_has_Moves_pov.sql;