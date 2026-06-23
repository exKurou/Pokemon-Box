CREATE TABLE IF NOT EXISTS Especie (
    id_Especie INT AUTO_INCREMENT PRIMARY KEY,
    nome_Especie VARCHAR(45) NOT NULL,
    Cor_id_Cor INT,
    Shape_id_Shape INT,
    Categoria_id_Categoria INT,
    base_hp INT NOT NULL,
    base_atk INT NOT NULL,
    base_def INT NOT NULL,
    base_sp_atk INT NOT NULL,
    base_sp_def INT NOT NULL,
    base_spd INT NOT NULL,
    FOREIGN KEY (Cor_id_Cor) REFERENCES Cor(id_Cor),
    FOREIGN KEY (Shape_id_Shape) REFERENCES Shape(id_Shape),
    FOREIGN KEY (Categoria_id_Categoria) REFERENCES Categoria(id_Categoria)
);