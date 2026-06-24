-- Criação da tabela com as chaves estrangeiras
CREATE TABLE IF NOT EXISTS Eficacia (
    id_Tipo_Atacante INT,
    id_Tipo_Defensor INT,
    multiplicador DECIMAL(3,2) NOT NULL,
    PRIMARY KEY (id_Tipo_Atacante, id_Tipo_Defensor),
    FOREIGN KEY (id_Tipo_Atacante) REFERENCES Tipagem(id_Tipagem),
    FOREIGN KEY (id_Tipo_Defensor) REFERENCES Tipagem(id_Tipagem)
);

-- 1º Passo: Preenche as 400 combinações com 1.00 automaticamente
INSERT IGNORE INTO Eficacia (id_Tipo_Atacante, id_Tipo_Defensor, multiplicador)
SELECT a.id_Tipagem, d.id_Tipagem, 1.00
FROM Tipagem a
CROSS JOIN Tipagem d;

-- 2º Passo: Atualiza as exceções da tabela de tipos

-- Normal (1)
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 1 AND id_Tipo_Defensor IN (11, 17);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 1 AND id_Tipo_Defensor = 15;

-- Fire (2)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 2 AND id_Tipo_Defensor IN (6, 12, 13, 17);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 2 AND id_Tipo_Defensor IN (2, 4, 11, 14);

-- Fighting (3)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 3 AND id_Tipo_Defensor IN (1, 11, 12, 16, 17);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 3 AND id_Tipo_Defensor IN (5, 7, 10, 13, 18);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 3 AND id_Tipo_Defensor = 15;

-- Water (4)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 4 AND id_Tipo_Defensor IN (2, 9, 11);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 4 AND id_Tipo_Defensor IN (4, 6, 14);

-- Flying (5)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 5 AND id_Tipo_Defensor IN (3, 6, 13);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 5 AND id_Tipo_Defensor IN (8, 11, 17);

-- Grass (6)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 6 AND id_Tipo_Defensor IN (4, 9, 11);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 6 AND id_Tipo_Defensor IN (2, 5, 6, 7, 13, 14, 17);

-- Poison (7)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 7 AND id_Tipo_Defensor IN (6, 18);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 7 AND id_Tipo_Defensor IN (7, 9, 11, 15);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 7 AND id_Tipo_Defensor = 17;

-- Electric (8)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 8 AND id_Tipo_Defensor IN (4, 5);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 8 AND id_Tipo_Defensor IN (6, 8, 14);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 8 AND id_Tipo_Defensor = 9;

-- Ground (9)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 9 AND id_Tipo_Defensor IN (2, 7, 8, 11, 17);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 9 AND id_Tipo_Defensor IN (6, 13);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 9 AND id_Tipo_Defensor = 5;

-- Psychic (10)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 10 AND id_Tipo_Defensor IN (3, 7);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 10 AND id_Tipo_Defensor IN (10, 17);
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 10 AND id_Tipo_Defensor = 16;

-- Rock (11)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 11 AND id_Tipo_Defensor IN (2, 5, 12, 13);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 11 AND id_Tipo_Defensor IN (3, 9, 17);

-- Ice (12)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 12 AND id_Tipo_Defensor IN (5, 6, 9, 14);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 12 AND id_Tipo_Defensor IN (2, 4, 12, 17);

-- Bug (13)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 13 AND id_Tipo_Defensor IN (6, 10, 16);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 13 AND id_Tipo_Defensor IN (2, 3, 5, 7, 15, 17, 18);

-- Dragon (14)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 14 AND id_Tipo_Defensor = 14;
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 14 AND id_Tipo_Defensor = 17;
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 14 AND id_Tipo_Defensor = 18;

-- Ghost (15)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 15 AND id_Tipo_Defensor IN (10, 15);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 15 AND id_Tipo_Defensor = 16;
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 15 AND id_Tipo_Defensor = 1;

-- Dark (16)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 16 AND id_Tipo_Defensor IN (10, 15);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 16 AND id_Tipo_Defensor IN (3, 16, 18);

-- Steel (17)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 17 AND id_Tipo_Defensor IN (11, 12, 18);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 17 AND id_Tipo_Defensor IN (2, 4, 8, 17);

-- Fairy (18)
UPDATE Eficacia SET multiplicador = 2.00 WHERE id_Tipo_Atacante = 18 AND id_Tipo_Defensor IN (3, 14, 16);
UPDATE Eficacia SET multiplicador = 0.50 WHERE id_Tipo_Atacante = 18 AND id_Tipo_Defensor IN (2, 7, 17);

-- Stellar (19)
UPDATE Eficacia SET multiplicador = 1.20 WHERE id_Tipo_Atacante = 19;

-- ??? (20)
-- Como a regra do "???" é 0x para TUDO que bate e defende, 
-- rodar isso por último garante que até o 1.2x do Stellar seja sobrescrito se ele atacar um "???"
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Atacante = 20;
UPDATE Eficacia SET multiplicador = 0.00 WHERE id_Tipo_Defensor = 20;