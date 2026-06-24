CREATE TABLE IF NOT EXISTS Natureza (
    id_Natureza INT AUTO_INCREMENT PRIMARY KEY,
    nome_Nature VARCHAR(30) NOT NULL,
    stat_increase ENUM('Attack', 'Defense', 'Sp.Atk', 'Sp.Def', 'Speed') NOT NULL,
    stat_decrease ENUM('Attack', 'Defense', 'Sp.Atk', 'Sp.Def', 'Speed') NOT NULL
);

-- Natures Neutras (Aumentam e diminuem o mesmo stat)
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Hardy', 'Attack', 'Attack'),
('Docile', 'Defense', 'Defense'),
('Bashful', 'Sp.Atk', 'Sp.Atk'),
('Quirky', 'Sp.Def', 'Sp.Def'),
('Serious', 'Speed', 'Speed');

-- Natures que aumentam Attack
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Lonely', 'Attack', 'Defense'),
('Adamant', 'Attack', 'Sp.Atk'),
('Naughty', 'Attack', 'Sp.Def'),
('Brave', 'Attack', 'Speed');

-- Natures que aumentam Defense
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Bold', 'Defense', 'Attack'),
('Impish', 'Defense', 'Sp.Atk'),
('Lax', 'Defense', 'Sp.Def'),
('Relaxed', 'Defense', 'Speed');

-- Natures que aumentam Sp.Atk
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Modest', 'Sp.Atk', 'Attack'),
('Mild', 'Sp.Atk', 'Defense'),
('Rash', 'Sp.Atk', 'Sp.Def'),
('Quiet', 'Sp.Atk', 'Speed');

-- Natures que aumentam Sp.Def
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Calm', 'Sp.Def', 'Attack'),
('Gentle', 'Sp.Def', 'Defense'),
('Careful', 'Sp.Def', 'Sp.Atk'),
('Sassy', 'Sp.Def', 'Speed');

-- Natures que aumentam Speed
INSERT INTO Natureza (nome_Nature, stat_increase, stat_decrease) VALUES
('Timid', 'Speed', 'Attack'),
('Hasty', 'Speed', 'Defense'),
('Jolly', 'Speed', 'Sp.Atk'),
('Naive', 'Speed', 'Sp.Def');