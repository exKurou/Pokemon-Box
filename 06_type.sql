CREATE TABLE IF NOT EXISTS Tipagem (
    id_Tipagem INT AUTO_INCREMENT PRIMARY KEY,
    nome_Tipagem VARCHAR(45) NOT NULL
);

INSERT INTO Tipagem (nome_Tipagem) VALUES 
('Normal'), -- ID 1
('Fire'), -- ID 2
('Fighting'), -- ID 3
('Water'), -- ID 4
('Flying'), -- ID 5
('Grass'), -- ID 6
('Poison'), -- ID 7
('Electric'), -- ID 8
('Ground'), -- ID 9
('Psychic'), -- ID 10
('Rock'), -- ID 11
('Ice'), -- ID 12
('Bug'), -- ID 13
('Dragon'), -- ID 14
('Ghost'), -- ID 15
('Dark'), -- ID 16
('Steel'), -- ID 17
('Fairy'), -- ID 18
('Stellar'), -- ID 19
('???'); -- ID 20