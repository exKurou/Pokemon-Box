-- Teste do trigger 1

-- VISUALIZAÇÃO DO ANTES (INSERT)

-- Vamos verificar os Pokémon atualmente cadastrados na tabela
SELECT idPokemon, apelido, nivel FROM individual;

-- Teste A: Tentativa de inserção com Nível inválido (Abaixo do limite)
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelZero', 'M', 0, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

-- Teste B: Tentativa de inserção com Nível inválido (Acima do limite)
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelTreze', 'F', 101, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

-- Teste C: Inserção com Nível válido
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelOk', 'N', 50, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- VISUALIZAÇÃO DO DEPOIS (INSERT) / ANTES (UPDATE)
-- Comprova que apenas o Pokémon 'NivelOk' foi inserido
SELECT idPokemon, apelido, nivel FROM individual;


-- TESTE DE UPDATE
UPDATE individual SET nivel = 150 WHERE apelido = 'NivelOk';

-- Teste E: Atualizar para um nível VÁLIDO (Cenário de Sucesso)
UPDATE individual SET nivel = 100 WHERE apelido = 'NivelOk';


-- VISUALIZAÇÃO DO DEPOIS (UPDATE)
SELECT idPokemon, apelido, nivel FROM individual;

-- Teste do trigger 2

-- VISUALIZAÇÃO DO ANTES 

-- Verificar se a espécie com ID 6 possui alguma habilidade cadastrada 
SELECT * FROM Especie_has_Habilidade WHERE Especie_id_Especie = 6; --id 6 é o charizard

-- ATIVANDO O TRIGGER

-- Inserindo a 3ª habilidade (Deve funcionar) 
INSERT INTO Especie_has_Habilidade (Especie_id_Especie, Habilidade_id_Habilidade) VALUES (6, 53); 

-- TENTATIVA DE INSERIR A 4ª HABILIDADE
 INSERT INTO Especie_has_Habilidade (Especie_id_Especie, Habilidade_id_Habilidade) VALUES (6, 38); 

-- VISUALIZAÇÃO DO DEPOIS 

-- Executamos o SELECT novamente para demonstrar que apenas as 3 primeiras habilidades foram realmente gravadas no banco de dados. 
SELECT * FROM Especie_has_Habilidade WHERE Especie_id_Especie = 6; 

-- Teste do trigger 3

-- VISUALIZAÇÃO DO ANTES

-- Verificando as habilidades associadas à espécie 1 (Bulbasaur)
SELECT * FROM Especie_has_Habilidade WHERE Especie_id_Especie = 1;

-- Verificando se há algum Pokémon na tabela individual com dados parecidos
SELECT idPokemon, apelido, Especie_id_Especie, Ability_id_Ability FROM individual WHERE Especie_id_Especie = 1;

-- OPERAÇÃO QUE ATIVA O TRIGGER 

-- Teste A: Tentando inserir uma habilidade inválida para a espécie 1
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestFalha', 'M', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 8); -- 8 é uma habilidade (Run Away)  que a espécie 1 não tem

-- Teste B: Inserindo um Pokémon com uma habilidade válida
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSucesso', 'F', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1); -- 1 é uma habilidade válida (Overgrow)

-- VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, Especie_id_Especie, Ability_id_Ability FROM individual WHERE Especie_id_Especie = 1;

-- Teste do trigger 4

-- VISUALIZAÇÃO DO ANTES
-- Verifica quais movimentos o Pokémon individual (ID 10) possui equipados atualmente
SELECT * FROM Pokemon_has_Movimentos WHERE Pokemon_idPokemon = 10;


-- [6.2] OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de ensinar Terremoto (ID 89) para o Pikachu ID 10 
INSERT INTO Pokemon_has_Movimentos (Pokemon_idPokemon, Movimentos_id_Movimentos) VALUES (10, 89);


-- Teste B: Tentativa de ensinar um movimento válido 
INSERT INTO Pokemon_has_Movimentos (Pokemon_idPokemon, Movimentos_id_Movimentos) VALUES (10, 81);


-- VISUALIZAÇÃO DO DEPOIS
SELECT * FROM Pokemon_has_Movimentos WHERE Pokemon_idPokemon = 10;

-- Teste do trigger 5

-- VISUALIZAÇÃO DO ANTES 
-- Verifica se o indivíduo ID 53 (Paras) possui algum movimento associado
SELECT * FROM Pokemon_has_Movimentos WHERE Pokemon_idPokemon = 53; 

-- OPERAÇÃO QUE ATIVA O TRIGGER 
-- Já está com 2 movimentos inseridos
INSERT INTO Pokemon_has_Movimentos (Pokemon_idPokemon, Movimentos_id_Movimentos) VALUES (53, 31);
INSERT INTO Pokemon_has_Movimentos (Pokemon_idPokemon, Movimentos_id_Movimentos) VALUES (53, 45);

-- TENTATIVA DE INSERIR O 5º MOVIMENTO 
INSERT INTO Pokemon_has_Movimentos (Pokemon_idPokemon, Movimentos_id_Movimentos) VALUES (53, 5);


-- VISUALIZAÇÃO DO DEPOIS
-- Executa o SELECT novamente para comprovar que o banco barrou o 5º movimento
SELECT * FROM Pokemon_has_Movimentos WHERE Pokemon_idPokemon = 53;

-- Teste do trigger 6

-- VISUALIZAÇÃO DO ANTES
SELECT idPokemon, apelido, iv_HP, iv_Atk, iv_Def FROM individual;


-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com IV inválido(iv_HP igual a 32)
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVI_Erro', 'M', 5, 32, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- Teste B: Inserção com todos os IVs válido
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVI_Sucesso', 'F', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


--VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, iv_HP, iv_Atk, iv_Def FROM individual WHERE apelido LIKE 'TestVI%';

--Teste do trigger 7

-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com EV inválido
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVII_Erro', 'M', 50, 31, 31, 31, 31, 31, 31, 255, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- Teste B: Inserção com EVs válidos
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVII_Sucesso', 'F', 50, 31, 31, 31, 31, 31, 31, 4, 252, 0, 0, 0, 252, 1, 1, 1, 1);

-- VISUALIZAÇÃO DO DEPOIS
-- Comprova que apenas o Pokémon 'TestEV_Sucesso' foi devidamente guardado
SELECT idPokemon, apelido, ev_HP, ev_Atk FROM individual WHERE apelido LIKE 'TestVII%';

--Teste do trigger 8

-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com Soma de EVs inválidas
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSoma_Erro', 'M', 50, 31, 31, 31, 31, 31, 31, 252, 252, 0, 0, 0, 252, 1, 1, 1, 1);


-- Teste B: Inserção com Soma de EVs válida
INSERT INTO individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSoma_Sucesso', 'F', 50, 31, 31, 31, 31, 31, 31, 6, 252, 0, 0, 0, 252, 1, 1, 1, 1);


-- VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, (ev_HP + ev_Atk + ev_Def + ev_Sp_Atk + ev_Sp_Def + ev_Spd) AS total_evs 
FROM individual 
WHERE apelido LIKE 'TestSoma%';

--Teste do trigger 9

-- OPERAÇÕES QUE ATIVAM O TRIGGER
INSERT INTO Especie_has_Tipagem (Especie_id_Especie, Tipagem_id_Tipagem) VALUES (185, 2);

-- TENTATIVA DE INSERIR O 3º TIPO 
INSERT INTO Especie_has_Tipagem (Especie_id_Especie, Tipagem_id_Tipagem) VALUES (185, 9);


-- VISUALIZAÇÃO INTERMEDIÁRIA
-- Comprova que apenas os 2 primeiros tipos entraram no banco
SELECT * FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185;


-- OPERAÇÕES QUE ATIVAM O TRIGGER (MÍNIMO DE 1)
DELETE FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185 AND Tipagem_id_Tipagem = 2;

DELETE FROM Especie_has_Tipagem WHERE Especie_id_Especie = 55 AND Tipagem_id_Tipagem = 9;


-- VISUALIZAÇÃO DO DEPOIS
SELECT * FROM Especie_has_Tipagem WHERE Especie_id_Especie = 55;
