CREATE TABLE IF NOT EXISTS Tipagem (
    id_Tipagem INT AUTO_INCREMENT PRIMARY KEY,
    nome_Tipagem VARCHAR(45) NOT NULL
);

INSERT INTO Tipagem (nome_Tipagem) VALUES 
('Normal'), --1
('Fire'), --2
('Fighting'), --3
('Water'), --4
('Flying'), --5
('Grass'), --6
('Poison'), --7
('Electric'), --8
('Ground'), --9
('Psychic'), --10
('Rock'), --11
('Ice'), --12
('Bug'), --13
('Dragon'), --14
('Ghost'), --15
('Dark'), --16
('Steel'), --17
('Fairy'), --18
('Stellar'), --19
('???'); --20