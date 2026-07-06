-- 1 Trigger para manter o nível entre 1 e 100:

DELIMITER $$

-- Trigger para validação antes de INSERIR um novo Pokémon
CREATE TRIGGER trg_valida_nivel_insert
BEFORE INSERT ON Individual
FOR EACH ROW
BEGIN
    IF NEW.nivel < 1 OR NEW.nivel > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nível do Pokémon deve estar obrigatoriamente entre 1 e 100.';
    END IF;
END$$

CREATE TRIGGER trg_valida_nivel_update
BEFORE UPDATE ON Individual
FOR EACH ROW
BEGIN
    IF NEW.nivel < 1 OR NEW.nivel > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nível do Pokémon deve estar obrigatoriamente entre 1 e 100.';
    END IF;
END$$


-- 2. Limitar espécie a no máximo 3 habilidades

CREATE TRIGGER trg_limita_habilidades_especie
BEFORE INSERT ON Especie_has_Ability
FOR EACH ROW
BEGIN
    DECLARE total_habilidades INT;

    SELECT COUNT(*) INTO total_habilidades
    FROM Especie_has_Ability
    WHERE Especie_id_Especie = NEW.Especie_id_Especie;

    IF total_habilidades >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Uma espécie de Pokémon pode ter no máximo 3 habilidades cadastradas.';
    END IF;
END$$


-- 3. Validar se a Ability do Individual pertence à espécie dele

CREATE TRIGGER trg_valida_ability_individual_insert
BEFORE INSERT ON Individual
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Especie_has_Ability
        WHERE Especie_id_Especie = NEW.Especie_id_Especie
          AND Ability_id_Ability = NEW.Ability_id_Ability
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A habilidade selecionada não pertence à espécie deste Pokémon.';
    END IF;
END$$

CREATE TRIGGER trg_valida_ability_individual_update
BEFORE UPDATE ON Individual
FOR EACH ROW
BEGIN
    IF NEW.Especie_id_Especie <> OLD.Especie_id_Especie
       OR NEW.Ability_id_Ability <> OLD.Ability_id_Ability THEN

        IF NOT EXISTS (
            SELECT 1
            FROM Especie_has_Ability
            WHERE Especie_id_Especie = NEW.Especie_id_Especie
              AND Ability_id_Ability = NEW.Ability_id_Ability
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Erro: A habilidade selecionada não pertence à espécie deste Pokémon.';
        END IF;
    END IF;
END$$


-- 4. Validar se o movimento equipado pertence à espécie do Individual

CREATE TRIGGER trg_valida_movimento_individual
BEFORE INSERT ON Individual_has_Movimentos
FOR EACH ROW
BEGIN
    DECLARE id_da_especie INT DEFAULT NULL;

    SELECT Especie_id_Especie INTO id_da_especie
    FROM Individual
    WHERE idPokemon = NEW.Individual_idIndividual
    LIMIT 1;

    IF id_da_especie IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Individual não encontrado.';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM Especie_has_Movimentos
        WHERE Especie_id_Especie = id_da_especie
          AND Movimentos_id_Movimentos = NEW.Movimentos_id_Movimentos
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Movimento inválido. Este Pokémon não pode aprender esse movimento.';
    END IF;
END$$


-- 5. Limitar Individual a no máximo 4 movimentos equipados

CREATE TRIGGER trg_limita_movimentos_individual
BEFORE INSERT ON Individual_has_Movimentos
FOR EACH ROW
BEGIN
    DECLARE total_movimentos INT;

    SELECT COUNT(*) INTO total_movimentos
    FROM Individual_has_Movimentos
    WHERE Individual_idIndividual = NEW.Individual_idIndividual;

    IF total_movimentos >= 4 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Um Pokémon pode ter no máximo 4 movimentos equipados.';
    END IF;
END$$


-- 6. Validar IVs entre 0 e 31

CREATE TRIGGER trg_valida_iv_insert
BEFORE INSERT ON Individual
FOR EACH ROW
BEGIN
    IF NEW.iv_HP < 0 OR NEW.iv_HP > 31
       OR NEW.iv_Atk < 0 OR NEW.iv_Atk > 31
       OR NEW.iv_Def < 0 OR NEW.iv_Def > 31
       OR NEW.iv_Sp_Atk < 0 OR NEW.iv_Sp_Atk > 31
       OR NEW.iv_Sp_Def < 0 OR NEW.iv_Sp_Def > 31
       OR NEW.iv_Spd < 0 OR NEW.iv_Spd > 31 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Todos os IVs devem estar obrigatoriamente entre 0 e 31.';
    END IF;
END$$

CREATE TRIGGER trg_valida_iv_update
BEFORE UPDATE ON Individual
FOR EACH ROW
BEGIN
    IF NEW.iv_HP < 0 OR NEW.iv_HP > 31
       OR NEW.iv_Atk < 0 OR NEW.iv_Atk > 31
       OR NEW.iv_Def < 0 OR NEW.iv_Def > 31
       OR NEW.iv_Sp_Atk < 0 OR NEW.iv_Sp_Atk > 31
       OR NEW.iv_Sp_Def < 0 OR NEW.iv_Sp_Def > 31
       OR NEW.iv_Spd < 0 OR NEW.iv_Spd > 31 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Todos os IVs devem estar obrigatoriamente entre 0 e 31.';
    END IF;
END$$


-- 7. Validar cada EV entre 0 e 252

CREATE TRIGGER trg_valida_ev_insert
BEFORE INSERT ON Individual
FOR EACH ROW
BEGIN
    IF NEW.ev_HP < 0 OR NEW.ev_HP > 252
       OR NEW.ev_Atk < 0 OR NEW.ev_Atk > 252
       OR NEW.ev_Def < 0 OR NEW.ev_Def > 252
       OR NEW.ev_Sp_Atk < 0 OR NEW.ev_Sp_Atk > 252
       OR NEW.ev_Sp_Def < 0 OR NEW.ev_Sp_Def > 252
       OR NEW.ev_Spd < 0 OR NEW.ev_Spd > 252 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Cada EV deve estar obrigatoriamente entre 0 e 252.';
    END IF;
END$$

CREATE TRIGGER trg_valida_ev_update
BEFORE UPDATE ON Individual
FOR EACH ROW
BEGIN
    IF NEW.ev_HP < 0 OR NEW.ev_HP > 252
       OR NEW.ev_Atk < 0 OR NEW.ev_Atk > 252
       OR NEW.ev_Def < 0 OR NEW.ev_Def > 252
       OR NEW.ev_Sp_Atk < 0 OR NEW.ev_Sp_Atk > 252
       OR NEW.ev_Sp_Def < 0 OR NEW.ev_Sp_Def > 252
       OR NEW.ev_Spd < 0 OR NEW.ev_Spd > 252 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Cada EV deve estar obrigatoriamente entre 0 e 252.';
    END IF;
END$$


-- 8. Validar soma total dos EVs entre 0 e 510

CREATE TRIGGER trg_valida_ev_total_insert
BEFORE INSERT ON Individual
FOR EACH ROW
BEGIN
    DECLARE soma_evs INT;

    SET soma_evs =
        NEW.ev_HP +
        NEW.ev_Atk +
        NEW.ev_Def +
        NEW.ev_Sp_Atk +
        NEW.ev_Sp_Def +
        NEW.ev_Spd;

    IF soma_evs < 0 OR soma_evs > 510 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A soma total dos EVs de um Pokémon não pode ultrapassar 510 pontos.';
    END IF;
END$$

CREATE TRIGGER trg_valida_ev_total_update
BEFORE UPDATE ON Individual
FOR EACH ROW
BEGIN
    DECLARE soma_evs INT;

    SET soma_evs =
        NEW.ev_HP +
        NEW.ev_Atk +
        NEW.ev_Def +
        NEW.ev_Sp_Atk +
        NEW.ev_Sp_Def +
        NEW.ev_Spd;

    IF soma_evs < 0 OR soma_evs > 510 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A soma total dos EVs de um Pokémon não pode ultrapassar 510 pontos.';
    END IF;
END$$


-- 9. Validar tipagem: máximo 2 tipos e mínimo 1 tipo por espécie

CREATE TRIGGER trg_limita_tipagem_max
BEFORE INSERT ON Especie_has_Tipagem
FOR EACH ROW
BEGIN
    DECLARE total_tipos INT;

    SELECT COUNT(*) INTO total_tipos
    FROM Especie_has_Tipagem
    WHERE Especie_id_Especie = NEW.Especie_id_Especie;

    IF total_tipos >= 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Uma espécie de Pokémon pode ter no máximo 2 tipos associados.';
    END IF;
END$$

CREATE TRIGGER trg_limita_tipagem_min
BEFORE DELETE ON Especie_has_Tipagem
FOR EACH ROW
BEGIN
    DECLARE total_tipos INT;

    SELECT COUNT(*) INTO total_tipos
    FROM Especie_has_Tipagem
    WHERE Especie_id_Especie = OLD.Especie_id_Especie;

    IF total_tipos <= 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Operação cancelada. Uma espécie de Pokémon deve possuir no mínimo 1 tipo.';
    END IF;
END$$

DELIMITER ;