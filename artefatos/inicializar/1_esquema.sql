CREATE DATABASE IF NOT EXISTS pokemon_box;
USE pokemon_box;

-- ===================================================================================
-- 1. TABELAS INDEPENDENTES (Sem Chaves Estrangeiras)
-- ===================================================================================

CREATE TABLE IF NOT EXISTS Shape (
    id_Shape INT AUTO_INCREMENT PRIMARY KEY,
    nome_Shape VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS Cor (
    id_Cor INT AUTO_INCREMENT PRIMARY KEY,
    nome_Cor VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS Egg_Group (
    id_Egg_Group INT AUTO_INCREMENT PRIMARY KEY,
    nome_Egg_Group VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS Categoria (
    id_Categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_Categoria VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS Ability (
    id_Ability INT AUTO_INCREMENT PRIMARY KEY,
    nome_Ability VARCHAR(45) NOT NULL,
    descricao_Ability TEXT
);

CREATE TABLE IF NOT EXISTS Tipagem (
    id_Tipagem INT AUTO_INCREMENT PRIMARY KEY,
    nome_Tipagem VARCHAR(45) NOT NULL
);

CREATE TABLE IF NOT EXISTS Natureza (
    id_Natureza INT AUTO_INCREMENT PRIMARY KEY,
    nome_Nature VARCHAR(30) NOT NULL,
    stat_increase ENUM('Attack', 'Defense', 'Sp.Atk', 'Sp.Def', 'Speed') NOT NULL,
    stat_decrease ENUM('Attack', 'Defense', 'Sp.Atk', 'Sp.Def', 'Speed') NOT NULL
);

CREATE TABLE IF NOT EXISTS Pokeball (
    id_Pokeball INT AUTO_INCREMENT PRIMARY KEY,
    nome_Pokeball VARCHAR(50) NOT NULL,
    descricao_Pokeball TEXT
);

CREATE TABLE IF NOT EXISTS Held_Item (
    id_Item INT AUTO_INCREMENT PRIMARY KEY,
    nome_Item VARCHAR(45) NOT NULL,
    descricao_Item TEXT
);

-- ===================================================================================
-- 2. TABELAS COM DEPENDÊNCIA
-- ===================================================================================

CREATE TABLE IF NOT EXISTS Especie (
    id_Especie INT AUTO_INCREMENT PRIMARY KEY,

    nome_Especie VARCHAR(45) NOT NULL, -- cada especie possui um nome
    Cor_id_Cor INT NOT NULL, -- cada especie é categorizada por uma cor predominante
    Shape_id_Shape INT NOT NULL, -- cada especie é categorizada por um tipo de corpo
    Categoria_id_Categoria INT NOT NULL, -- cada especie recebe um "título" que pode ser compartilhado por outras especies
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

    CONSTRAINT uq_especie_nome UNIQUE (nome_Especie),

    FOREIGN KEY (Cor_id_Cor) REFERENCES Cor(id_Cor),
    FOREIGN KEY (Shape_id_Shape) REFERENCES Shape(id_Shape),
    FOREIGN KEY (Categoria_id_Categoria) REFERENCES Categoria(id_Categoria)
);

CREATE TABLE IF NOT EXISTS Eficacia (
    id_Tipo_Atacante INT,
    id_Tipo_Defensor INT,
    multiplicador DECIMAL(3,2) NOT NULL,
    PRIMARY KEY (id_Tipo_Atacante, id_Tipo_Defensor),
    FOREIGN KEY (id_Tipo_Atacante) REFERENCES Tipagem(id_Tipagem),
    FOREIGN KEY (id_Tipo_Defensor) REFERENCES Tipagem(id_Tipagem)
);

CREATE TABLE IF NOT EXISTS Movimentos (
    id_Movimentos INT AUTO_INCREMENT PRIMARY KEY,

    nome_Movimentos VARCHAR(50) NOT NULL, -- todo movimento possui um nome
    categoria_Movimentos ENUM('Physical', 'Special', 'Status') NOT NULL, -- os movimentos possuem 3 categorias: Physical, Special, Status; Physical são os que realizam contato físico com o alvo, Special não realiza contato físico com o alvo e Status não causam dano diretamente, mas alteram as condições do combate
    acuracia_Movimentos TINYINT, -- chance de acerto base do movimento
    power_point_Movimentos TINYINT NOT NULL, -- quantidade de vezes que o movimento pode ser usado
    power_Movimentos INT, -- dano base do movimento, NULL no caso dos Status
    efeito_Movimentos TEXT, -- o que ele faz além de causar dano, se causar dano
    Tipagem_id_Tipagem INT NOT NULL, -- todo movimento possui uma tipagem

    FOREIGN KEY (Tipagem_id_Tipagem) REFERENCES Tipagem(id_Tipagem)
);

-- ===================================================================================
-- 3. TABELAS DE LIGAÇÃO E O POKÉMON INDIVIDUAL
-- ===================================================================================

-- Relacionamento N:M entre Especie e Habilidade
CREATE TABLE IF NOT EXISTS Especie_has_Ability (
    Especie_id_Especie INT,
    Ability_id_Ability INT,
    PRIMARY KEY (Especie_id_Especie, Ability_id_Ability),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Ability_id_Ability) REFERENCES Ability(id_Ability)
);

CREATE TABLE IF NOT EXISTS Especie_has_Egg_Group (
    Especie_id_Especie INT,
    Egg_Group_id_Egg_Group INT,
    PRIMARY KEY (Especie_id_Especie, Egg_Group_id_Egg_Group),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Egg_Group_id_Egg_Group) REFERENCES Egg_Group(id_Egg_Group)
);

-- Relacionamento N:M entre Especie e Tipagem
CREATE TABLE IF NOT EXISTS Especie_has_Tipagem (
    Especie_id_Especie INT,
    Tipagem_id_Tipagem INT,
    PRIMARY KEY (Especie_id_Especie, Tipagem_id_Tipagem),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Tipagem_id_Tipagem) REFERENCES Tipagem(id_Tipagem)
);

-- Relacionamento N:M entre Especie e Movimentos (Quais movimentos a espécie APRENDE)
CREATE TABLE IF NOT EXISTS Especie_has_Movimentos (
    Especie_id_Especie INT,
    Movimentos_id_Movimentos INT,
    PRIMARY KEY (Especie_id_Especie, Movimentos_id_Movimentos),
    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Movimentos_id_Movimentos) REFERENCES Movimentos(id_Movimentos)
);

CREATE TABLE IF NOT EXISTS Evolution (
    estagio_atual INT NOT NULL,
    proximo_estagio INT NOT NULL,
    evolution_method TEXT,
    
    PRIMARY KEY (estagio_atual, proximo_estagio), -- Chave primária composta
    
    FOREIGN KEY (estagio_atual) REFERENCES Especie(id_Especie),
    FOREIGN KEY (proximo_estagio) REFERENCES Especie(id_Especie)
);

CREATE TABLE IF NOT EXISTS Individual (
    
    idIndividual INT AUTO_INCREMENT PRIMARY KEY,

    apelido VARCHAR(45), -- O treinador pode apelidar seu pokemon, para que ele possa diferenciar mais facilmente individuos da mesma especie, se optar por não fazer, o nome da especie é exibido como apelido
    genero ENUM('M', 'F', 'N') NOT NULL, -- pokemons podem ser macho, femeas ou neutros (nem toda a especie possui generos)
    pokerus TINYINT(1) DEFAULT 0, -- um vírus que afeta o ganho de EVs (EVs são explicados abaixo)
    nivel TINYINT NOT NULL DEFAULT 1, -- medida da força atual de um Pokémon 
    shiny TINYINT(1) DEFAULT 0, -- um Pokemon Shiny é um individuo com uma coloração diferente da usual para sua espécie

    -- IVs (Individual Values) são um conjunto imutável de valores numéricos que funcionam como o equivalente aos genes de um Pokémon; são fundamentais para determinar os atributos (*stats*) de um Pokémon, sendo responsáveis ​​pela grande variação nesses atributos entre Pokémon não treinados da mesma espécie
    iv_HP INT NOT NULL, -- de vida
    iv_Atk INT NOT NULL, -- de ataque físico
    iv_Def INT NOT NULL, -- de defesa física
    iv_Sp_Atk INT NOT NULL, -- de ataque "magico"
    iv_Sp_Def INT NOT NULL, -- de defesa "magica"
    iv_Spd INT NOT NULL, -- de velocidade
    
    -- EVs (Effort Values) são um conjunto mutável de valores que contribuem para os atributos (*stats*) de um Pokémon individual nos jogos das séries principal e secundária de Pokémon. Eles são obtidos principalmente ao derrotar Pokémon em batalha, dependendo de qual Pokémon foi derrotado
    ev_HP INT NOT NULL, -- de vida
    ev_Atk INT NOT NULL, -- de ataque físico
    ev_Def INT NOT NULL, -- de defesa física
    ev_Sp_Atk INT NOT NULL, -- de ataque "magico"
    ev_Sp_Def INT NOT NULL, -- de defesa "magica"
    ev_Spd INT NOT NULL, -- de velocidade

    Especie_id_Especie INT NOT NULL, -- determina a especie do individuo
    Natureza_id_Natureza INT NOT NULL, -- determina a natureza do individuo, entre outras coisas, é importante pois a natureza pode aumentar, diminuir ou manter neutro alguns atributos
    Pokeball_id_Pokeball INT NOT NULL, -- determina em qual pokebola o individuo foi capturado
    Held_Item_id_Item INT, -- determina qual item o pokemon está segurando
    Ability_id_Ability INT NOT NULL, -- determina qual habilidade esse individuo possui entre as habilidades disponíveis da especie

    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Natureza_id_Natureza) REFERENCES Natureza(id_Natureza),
    FOREIGN KEY (Pokeball_id_Pokeball) REFERENCES Pokeball(id_Pokeball),
    FOREIGN KEY (Held_Item_id_Item) REFERENCES Held_Item(id_Item),
    FOREIGN KEY (Ability_id_Ability) REFERENCES Ability(id_Ability)
);

-- Relacionamento N:M entre Individuo e Movimentos (Quais movimentos o Pokémon TEM equipados)
CREATE TABLE IF NOT EXISTS Individual_has_Movimentos (
    Individual_idIndividual INT NOT NULL,
    Movimentos_id_Movimentos INT,
    PRIMARY KEY (Individual_idIndividual, Movimentos_id_Movimentos),
    FOREIGN KEY (Individual_idIndividual) REFERENCES Individual(idIndividual),
    FOREIGN KEY (Movimentos_id_Movimentos) REFERENCES Movimentos(id_Movimentos)
);