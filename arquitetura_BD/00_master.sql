-- Arquivo mestre de instalacao do banco
CREATE DATABASE IF NOT EXISTS pokemon_box;
USE pokemon_box;

source 01_shape.sql;
source 02_color.sql;
source 03_egg_group.sql;
source 04_category.sql;
source 05_ability.sql;
source 06_type.sql;
source 07_effective.sql;
source 08_moves.sql;
source 09_especie.sql;
source 10_nature.sql;
source 11_pokeball.sql;
source 12_held_item.sql;
source 13_individual.sql;
source 14_relacionamentos.sql;
source 15_evolution.sql;