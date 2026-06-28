-- 1 Trigger para manter o nível entre 1 e 100:

DELIMITER $$

-- Trigger para validação antes de INSERIR um novo Pokémon
CREATE TRIGGER trg_valida_nivel_insert BEFORE INSERT ON individual
FOR EACH ROW
BEGIN
    IF NEW.nivel < 1 OR NEW.nivel > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nível do Pokémon deve estar obrigatoriamente entre 1 e 100.';
    END IF;
END$$

-- Trigger para validação antes de ATUALIZAR um Pokémon existente
CREATE TRIGGER trg_valida_nivel_update BEFORE UPDATE ON individual
FOR EACH ROW
BEGIN
    IF NEW.nivel < 1 OR NEW.nivel > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nível do Pokémon deve estar obrigatoriamente entre 1 e 100.';
    END IF;
END$$

DELIMITER ;


-- 2 Este trigger roda antes de inserir um novo vínculo na tabela Especie_has_Habilidade. Se a espécie já tiver 3 habilidades, ele barra a inserção. 

DELIMITER $$

CREATE TRIGGER trg_limita_habilidades_especie BEFORE INSERT ON Especie_has_Habilidade
FOR EACH ROW
BEGIN
    DECLARE total_habilidades INT;

    -- Conta quantas habilidades a espécie já possui cadastrada
    SELECT COUNT(*) INTO total_habilidades
    FROM Especie_has_Habilidade
    WHERE Especie_id_Especie = NEW.Especie_id_Especie;

    -- Se já existirem 3, impede o cadastro da quarta
    IF total_habilidades >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Uma espécie de Pokémon pode ter no máximo 3 habilidades cadastradas.';
    END IF;
END$$

DELIMITER ;

-- 3 Esse outro valida se a habilidade escolhido é possível para a espécie do pokemon.

DELIMITER $$

CREATE TRIGGER trg_valida_habilidade_individual_insert BEFORE INSERT ON individual
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Especie_has_Habilidade 
        WHERE Especie_id_Especie = NEW.Especie_id_Especie 
          AND Habilidade_id_Habilidade = NEW.Ability_id_Ability
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A habilidade selecionada não é válida ou não pertence a esta espécie de Pokémon.';
    END IF;
END$$

CREATE TRIGGER trg_valida_habilidade_individual_update BEFORE UPDATE ON individual
FOR EACH ROW
BEGIN
    IF NEW.Ability_id_Ability <> OLD.Ability_id_Ability OR NEW.Especie_id_Especie <> OLD.Especie_id_Especie THEN
        IF NOT EXISTS (
            SELECT 1 FROM Especie_has_Habilidade 
            WHERE Especie_id_Especie = NEW.Especie_id_Especie 
              AND Habilidade_id_Habilidade = NEW.Ability_id_Ability
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Erro: A habilidade selecionada não é válida para a espécie atual deste Pokémon.';
        END IF;
    END IF;
END$$

DELIMITER ;

-- 4 Não pode colocar em um pokemon um movimento que não é da especie

DELIMITER $$

CREATE TRIGGER trg_valida_movimento_pokemon BEFORE INSERT ON Pokemon_has_Movimentos
FOR EACH ROW
BEGIN
    DECLARE id_da_especie INT;

    -- 1. Busca a espécie do Pokémon individual que está tentando aprender o movimento
    SELECT Especie_id_Especie INTO id_da_especie
    FROM individual
    WHERE idPokemon = NEW.Pokemon_idPokemon;

    -- 2. Verifica se a combinação (Especie, Movimento) existe no catálogo da espécie
    IF NOT EXISTS (
        SELECT 1 
        FROM Especie_has_Moves 
        WHERE Especie_id_Especie = id_da_especie 
          AND Moves_id_Move = NEW.Movimentos_id_Movimentos
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Movimento inválido! Este Pokémon não pode aprender este movimento, pois ele não pertence à sua espécie.';
    END IF;
END$$

DELIMITER ;

-- 5 Relação movimento com pokemon(pode ter até 4)

--  Este trigger roda antes de inserir um novo vínculo na tabela Pokemon_has_Movimentos. Se o pokémon já tiver 4 movimentos, ele barra a inserção. 

DELIMITER $$

CREATE TRIGGER trg_limita_movimento_especie BEFORE INSERT ON Pokemon_has_Movimentos
FOR EACH ROW
BEGIN
    DECLARE total_movimentos INT;

    -- Conta quantos movimentos a espécie já possui cadastrados
    SELECT COUNT(*) INTO total_movimentos 
    FROM Especie_has_Moves
    WHERE Especie_id_Especie = NEW.Especie_id_Especie;

    -- Se já existirem 4, impede o cadastro do quinto
    IF total_movimentos >= 4 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Uma espécie de Pokémon pode ter no máximo 4 movimentos cadastrados.';
    END IF;
END$$

DELIMITER ;

-- 6 validar IV de 0 a  (INSERT E UPDATE)

DELIMITER $$

-- Trigger para validar os IVs ao INSERIR um Pokémon
CREATE TRIGGER trg_valida_iv_insert BEFORE INSERT ON individual
FOR EACH ROW
BEGIN
    IF (NEW.iv_HP < 0 OR NEW.iv_HP > 31) OR
       (NEW.iv_Atk < 0 OR NEW.iv_Atk > 31) OR
       (NEW.iv_Def < 0 OR NEW.iv_Def > 31) OR
       (NEW.iv_Sp_Atk < 0 OR NEW.iv_Sp_Atk > 31) OR
       (NEW.iv_Sp_Def < 0 OR NEW.iv_Sp_Def > 31) OR
       (NEW.iv_Spd < 0 OR NEW.iv_Spd > 31) THEN
       
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Todos os IVs (Individual Values) devem estar obrigatoriamente entre 0 e 31.';
    END IF;
END$$

-- Trigger para validar os IVs ao ATUALIZAR um Pokémon
CREATE TRIGGER trg_valida_iv_update BEFORE UPDATE ON individual
FOR EACH ROW
BEGIN
    IF (NEW.iv_HP < 0 OR NEW.iv_HP > 31) OR
       (NEW.iv_Atk < 0 OR NEW.iv_Atk > 31) OR
       (NEW.iv_Def < 0 OR NEW.iv_Def > 31) OR
       (NEW.iv_Sp_Atk < 0 OR NEW.iv_Sp_Atk > 31) OR
       (NEW.iv_Sp_Def < 0 OR NEW.iv_Sp_Def > 31) OR
       (NEW.iv_Spd < 0 OR NEW.iv_Spd > 31) THEN
       
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Todos os IVs (Individual Values) devem estar obrigatoriamente entre 0 e 31.';
    END IF;
END$$

DELIMITER ;

-- 7 Validar se o EV de um stat está na margem 0 a 252

DELIMITER $$

-- Trigger para validar os EVs ao INSERIR um Pokémon
CREATE TRIGGER trg_valida_ev_insert BEFORE INSERT ON individual
FOR EACH ROW
BEGIN
    IF (NEW.ev_HP < 0 OR NEW.ev_HP > 252) OR
       (NEW.ev_Atk < 0 OR NEW.ev_Atk > 252) OR
       (NEW.ev_Def < 0 OR NEW.ev_Def > 252) OR
       (NEW.ev_Sp_Atk < 0 OR NEW.ev_Sp_Atk > 252) OR
       (NEW.ev_Sp_Def < 0 OR NEW.ev_Sp_Def > 252) OR
       (NEW.ev_Spd < 0 OR NEW.ev_Spd > 252) THEN
       
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Os EVs de cada atributo devem estar obrigatoriamente entre 0 e 252.';
    END IF;
END$$

-- Trigger para validar os EVs ao ATUALIZAR um Pokémon
CREATE TRIGGER trg_valida_ev_update BEFORE UPDATE ON individual
FOR EACH ROW
BEGIN
    IF (NEW.ev_HP < 0 OR NEW.ev_HP > 252) OR
       (NEW.ev_Atk < 0 OR NEW.ev_Atk > 252) OR
       (NEW.ev_Def < 0 OR NEW.ev_Def > 252) OR
       (NEW.ev_Sp_Atk < 0 OR NEW.ev_Sp_Atk > 252) OR
       (NEW.ev_Sp_Def < 0 OR NEW.ev_Sp_Def > 252) OR
       (NEW.ev_Spd < 0 OR NEW.ev_Spd > 252) THEN
       
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Os EVs de cada atributo devem estar obrigatoriamente entre 0 e 252.';
    END IF;
END$$

DELIMITER ;

--8 validar se a soma total dos EVs está na margem de 0 a 510

DELIMITER $$

-- Trigger para validar a soma dos EVs ao INSERIR
CREATE TRIGGER trg_valida_ev_total_insert BEFORE INSERT ON individual
FOR EACH ROW
BEGIN
    DECLARE soma_evs INT;
    
    -- Calcula a soma de todos os EV
    SET soma_evs = NEW.ev_HP + NEW.ev_Atk + NEW.ev_Def + NEW.ev_Sp_Atk + NEW.ev_Sp_Def + NEW.ev_Spd;

    IF soma_evs < 0 OR soma_evs > 510 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A soma total dos EVs de um Pokémon não pode ultrapassar 510 pontos.';
    END IF;
END$$

-- Trigger para validar a soma dos EVs ao ATUALIZAR
CREATE TRIGGER trg_valida_ev_total_update BEFORE UPDATE ON individual
FOR EACH ROW
BEGIN
    DECLARE soma_evs INT;
    
    -- Calcula a soma de todos os Effort Values
    SET soma_evs = NEW.ev_HP + NEW.ev_Atk + NEW.ev_Def + NEW.ev_Sp_Atk + NEW.ev_Sp_Def + NEW.ev_Spd;
    
    IF soma_evs < 0 OR soma_evs > 510 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A soma total dos EVs de um Pokémon não pode ultrapassar 510 pontos.';
    END IF;
END$$

DELIMITER ;

--9 Validar Tipagem, mínimo uma tipagem, máximo duas

DELIMITER $$

-- Trigger para garantir o max de 2 tipos por espécie
CREATE TRIGGER trg_limita_tipagem_max BEFORE INSERT ON Especie_has_Tipagem
FOR EACH ROW
BEGIN
    DECLARE total_tipos INT;

    -- Conta quantos tipos a espécie já possui
    SELECT COUNT(*) INTO total_tipos
    FROM Especie_has_Tipagem
    WHERE Especie_id_Especie = NEW.Especie_id_Especie;

    -- Se já tiver 2, impede a inserção do terceiro
    IF total_tipos >= 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Uma espécie de Pokémon pode ter no máximo 2 tipos associados.';
    END IF;
END$$

-- Trigger para garantir o min de 1 tipo por espécie
CREATE TRIGGER trg_limita_tipagem_min BEFORE DELETE ON Especie_has_Tipagem
FOR EACH ROW
BEGIN
    DECLARE total_tipos INT;

    -- Conta quantos tipos restam para essa espécie
    SELECT COUNT(*) INTO total_tipos
    FROM Especie_has_Tipagem
    WHERE Especie_id_Especie = OLD.Especie_id_Especie;

    -- Se restar apenas 1 tipo, impede que ele seja deletado
    IF total_tipos <= 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Operação cancelada. Uma espécie de Pokémon deve possuir obrigatoriamente no mínimo 1 tipo.';
    END IF;
END$$

DELIMITER ;

