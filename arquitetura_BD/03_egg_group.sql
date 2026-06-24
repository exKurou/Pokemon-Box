CREATE TABLE IF NOT EXISTS Egg_Group (
    id_Egg_Group INT AUTO_INCREMENT PRIMARY KEY,
    nome_Egg_Group VARCHAR(45) NOT NULL
);

INSERT INTO Egg_Group (nome_Egg_Group) VALUES 
('Monster'),            -- ID 1
('Human-Like'),         -- ID 2
('Water 1'),            -- ID 3
('Water 3'),            -- ID 4
('Bug'),                -- ID 5
('Mineral'),            -- ID 6
('Flying'),             -- ID 7
('Amorphous'),          -- ID 8
('Field'),              -- ID 9
('Water 2'),            -- ID 10
('Fairy'),              -- ID 11
('Ditto'),              -- ID 12
('Grass'),              -- ID 13
('Dragon'),             -- ID 14
('No Eggs Discovered'), -- ID 15
('Gender unknown');     -- ID 16