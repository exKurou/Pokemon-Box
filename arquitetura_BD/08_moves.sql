CREATE TABLE IF NOT EXISTS Movimentos (
    id_Movimentos INT AUTO_INCREMENT PRIMARY KEY,
    nome_Movimentos VARCHAR(50) NOT NULL,
    categoria_Movimentos ENUM('Physical', 'Special', 'Status') NOT NULL,
    acuracia_Movimentos TINYINT,
    power_point_Movimentos TINYINT NOT NULL,
    power_Movimentos TINYINT,
    efeito_Movimentos TEXT,
    Tipagem_id_Tipagem INT,
    FOREIGN KEY (Tipagem_id_Tipagem) REFERENCES Tipagem(id_Tipagem)
);