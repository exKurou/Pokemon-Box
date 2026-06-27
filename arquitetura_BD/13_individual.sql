CREATE TABLE IF NOT EXISTS individual (
    
    idPokemon INT AUTO_INCREMENT PRIMARY KEY,

    apelido VARCHAR(45), -- O treinador pode apelidar seu pokemon, para que ele possa diferenciar mais facilmente individuos da mesma especie, se optar por não fazer, o nome da especie é exibido como apelido
    genero ENUM('M', 'F', 'N') NOT NULL, -- pokemons podem ser macho, femeas ou neutros (nem toda a especie possui generos)
    pokerus TINYINT(1) DEFAULT 0, -- um vírus que afeta o ganho de EVs (EVs são explicados abaixo)
    nivel TINYINT NOT NULL DEFAULT 1, -- medida da força atual de um Pokémon 
    shiny TINYINT(1) DEFAULT 0, -- um Pokemon Shiny é um individuo com uma coloração diferente da usual para sua espécie

    -- IVs (Individual Values) são um conjunto imutável de valores numéricos que funcionam como o equivalente aos genes de um Pokémon; são fundamentais para determinar os atributos (*stats*) de um Pokémon, sendo responsáveis ​​pela grande variação nesses atributos entre Pokémon não treinados da mesma espécie
    iv_HP TINYINT NOT NULL, -- de vida
    iv_Atk TINYINT NOT NULL, -- de ataque físico
    iv_Def TINYINT NOT NULL, -- de defesa física
    iv_Sp_Atk TINYINT NOT NULL, -- de ataque "magico"
    iv_Sp_Def TINYINT NOT NULL, -- de defesa "magica"
    iv_Spd TINYINT NOT NULL, -- de velocidade
    
    -- EVs (Effort Values) são um conjunto mutável de valores que contribuem para os atributos (*stats*) de um Pokémon individual nos jogos das séries principal e secundária de Pokémon. Eles são obtidos principalmente ao derrotar Pokémon em batalha, dependendo de qual Pokémon foi derrotado
    ev_HP TINYINT NOT NULL, -- de vida
    ev_Atk TINYINT NOT NULL, -- de ataque físico
    ev_Def TINYINT NOT NULL, -- de defesa física
    ev_Sp_Atk TINYINT NOT NULL, -- de ataque "magico"
    ev_Sp_Def TINYINT NOT NULL, -- de defesa "magica"
    ev_Spd TINYINT NOT NULL, -- de velocidade

    Especie_id_Especie INT NOT NULL, -- determina a especie do individuo
    Natureza_id_Natureza INT NOT NULL, -- determina a natureza do individuo, entre outras coisas, é importante pois a natureza pode aumentar, diminuir ou manter neutro alguns atributos
    Pokeball_id_Pokeball INT NOT NULL, -- determina em qual pokebola o individuo foi capturado
    Held_Item_id_Item INT, -- determina qual item o pokemon está segurando
    Ability_id_Ability INT NOT NULL, -- determina qual habilidade esse individuo possui entre as habilidades disponíveis da especie

    FOREIGN KEY (Especie_id_Especie) REFERENCES Especie(id_Especie),
    FOREIGN KEY (Natureza_id_Natureza) REFERENCES Natureza(id_Natureza),
    FOREIGN KEY (Pokeball_id_Pokeball) REFERENCES Pokeball(id_Pokeball),
    FOREIGN KEY (Held_Item_id_Item) REFERENCES Held_Item(id_Item)
    FOREIGN KEY (Ability_id_Ability) REFERENCES Ability(id_Ability)
);