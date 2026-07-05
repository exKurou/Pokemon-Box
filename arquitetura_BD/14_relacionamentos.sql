-- Relacionamento N:M entre Especie e Habilidade
CREATE TABLE IF NOT EXISTS Especie_has_Habilidade (
    Especie_id_Especie INT,
    Habilidade_id_Habilidade INT,
    PRIMARY KEY (Especie_id_Especie, Habilidade_id_Habilidade),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Habilidade_id_Habilidade) REFERENCES Habilidade(id_Habilidade)
);

-- Relacionamento N:M entre Especie e Tipagem
CREATE TABLE IF NOT EXISTS Especie_has_Tipagem (
    Especie_id_Especie INT,
    Tipagem_id_Tipagem INT,
    PRIMARY KEY (Especie_id_Especie, Tipagem_id_Tipagem),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Tipagem_id_Tipagem) REFERENCES Tipagem(id_Tipagem)
);

CREATE TABLE IF NOT EXISTS Especie_has_Egg_Group (
    Especie_id_Especie INT,
    Egg_Group_id_Egg_Group INT,
    PRIMARY KEY (Especie_id_Especie, Egg_Group_id_Egg_Group),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Egg_Group_id_Egg_Group) REFERENCES Egg_Group(id_Egg_Group)
);

-- Relacionamento N:M entre Especie e Movimentos (Quais movimentos a espécie APRENDE)
CREATE TABLE IF NOT EXISTS Especie_has_Movimentos (
    Especie_id_Especie INT,
    Movimentos_id_Movimentos INT,
    PRIMARY KEY (Especie_id_Especie, Movimentos_id_Movimentos),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Movimentos_id_Movimentos) REFERENCES Movimentos(id_Movimentos)
);

-- Relacionamento N:M entre Pokemon e Movimentos (Quais movimentos o Pokémon TEM equipados)
CREATE TABLE IF NOT EXISTS Pokemon_has_Movimentos (
    Pokemon_idPokemon INT,
    Movimentos_id_Movimentos INT,
    PRIMARY KEY (Pokemon_idPokemon, Movimentos_id_Movimentos),
    FOREIGN KEY (Pokemon_idPokemon) REFERENCES Pokemon(idPokemon),
    FOREIGN KEY (Movimentos_id_Movimentos) REFERENCES Movimentos(id_Movimentos)
);