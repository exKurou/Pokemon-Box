CREATE TABLE IF NOT EXISTS Evolution (
    estagio_atual INT NOT NULL,
    proximo_estagio INT NOT NULL,
    evolution_method TEXT,
    
    PRIMARY KEY (estagio_atual, proximo_estagio), -- Chave primária composta
    
    FOREIGN KEY (estagio_atual) REFERENCES Especie(id_Especie),
    FOREIGN KEY (proximo_estagio) REFERENCES Especie(id_Especie)
);