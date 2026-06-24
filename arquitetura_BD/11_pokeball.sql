CREATE TABLE IF NOT EXISTS Pokeball (
    id_Pokeball INT AUTO_INCREMENT PRIMARY KEY,
    nome_Pokeball VARCHAR(50) NOT NULL,
    descricao_Pokeball TEXT
);

INSERT INTO Pokeball (nome_Pokeball, descricao_Pokeball) VALUES 
('Master Ball', 'A melhor Pokébola com o mais alto nível de performance. Com ela, você vai capturar qualquer Pokémon selvagem sem falhar.'),
('Ultra Ball', 'Uma Pokébola de ultra-performance que provê uma taxa de sucesso maior para capturar Pokémon do que a Great Ball.'),
('Great Ball', 'Uma Pokébola boa e de alta performance que provê uma taxa de sucesso maior para capturar Pokémon do que a Pokébola padrão.'),
('Poké Ball', 'Um dispositivo para capturar Pokémon selvagens. É jogada como uma bola em um Pokémon, encapsulando confortavelmente o seu alvo.');