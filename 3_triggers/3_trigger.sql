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
