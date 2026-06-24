CREATE TABLE IF NOT EXISTS Especie (
    id_Especie INT AUTO_INCREMENT PRIMARY KEY,

    nome_Especie VARCHAR(45) NOT NULL, -- cada especie possui um nome
    Cor_id_Cor INT, -- cada especie é categorizada por uma cor predominante
    Shape_id_Shape INT, -- cada especie é categorizada por um tipo de corpo
    Categoria_id_Categoria INT, -- cada especie recebe um "título" que pode ser compartilhado por outras especies
    dex_number INT NOT NULL, -- referente ao número do pokemon na pokedex nacional

    -- Stats (Atributos) refere-se a qualquer um dos vários parâmetros relacionados a Pokémon que podem afetar a ordem de turnos, o sucesso dos movimentos e o dano causado durante uma batalha. Determinando os atributos médios da especie, sendo afetados por IVs, por EVs e, com exceção do HP, pela Natureza 
    base_hp INT NOT NULL, -- referente aos pontos de vida médio da especie
    base_atk INT NOT NULL, -- referente ao ataque físico médio da especie
    base_def INT NOT NULL, -- referente à defesa física média da especie
    base_sp_atk INT NOT NULL, -- referente ao ataque mágico médio da especie
    base_sp_def INT NOT NULL, -- referente à defesa mágica média da especie
    base_spd INT NOT NULL, -- referente à velocidade média da especie

    -- Em alguns casos, há interação com o peso e a altura do pokemon; os jogos abstraem para um valor fixo para todos os individuos
    peso DECIMAL(5,2) NOT NULL, -- em quilos
    altura DECIMAL(5,2) NOT NULL, -- em metros

    FOREIGN KEY (Cor_id_Cor) REFERENCES Cor(id_Cor),
    FOREIGN KEY (Shape_id_Shape) REFERENCES Shape(id_Shape),
    FOREIGN KEY (Categoria_id_Categoria) REFERENCES Categoria(id_Categoria)
);