-- Teste do trigger 1

-- VISUALIZAÇÃO DO ANTES (INSERT)

-- Vamos verificar os Pokémon atualmente cadastrados na tabela
SELECT idPokemon, apelido, nivel FROM Individual;

-- Teste A: Tentativa de inserção com Nível inválido (Abaixo do limite)
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelZero', 'M', 0, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

-- Teste B: Tentativa de inserção com Nível inválido (Acima do limite)
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelTreze', 'F', 101, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

-- Teste C: Inserção com Nível válido
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('NivelOk', 'N', 50, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- VISUALIZAÇÃO DO DEPOIS (INSERT) / ANTES (UPDATE)
-- Comprova que apenas o Pokémon 'NivelOk' foi inserido
SELECT idPokemon, apelido, nivel FROM Individual;


-- TESTE DE UPDATE
UPDATE Individual SET nivel = 101 WHERE apelido = 'NivelOk';

-- Teste E: Atualizar para um nível VÁLIDO (Cenário de Sucesso)
UPDATE Individual SET nivel = 100 WHERE apelido = 'NivelOk';


-- VISUALIZAÇÃO DO DEPOIS (UPDATE)
SELECT idPokemon, apelido, nivel FROM Individual;

-- Teste do trigger 2

-- VISUALIZAÇÃO DO ANTES 

-- Verificar se a espécie com ID 6 possui alguma habilidade cadastrada 
SELECT * FROM Especie_has_Ability WHERE Especie_id_Especie = 6; -- id 6 é o Charizard

-- ATIVANDO O TRIGGER

-- Inserindo a 3ª habilidade (Deve funcionar) 
INSERT INTO Especie_has_Ability (Especie_id_Especie, Ability_id_Ability) VALUES (6, 53); 

-- TENTATIVA DE INSERIR A 4ª HABILIDADE
INSERT INTO Especie_has_Ability (Especie_id_Especie, Ability_id_Ability) VALUES (6, 38); 

-- VISUALIZAÇÃO DO DEPOIS 

-- Executamos o SELECT novamente para demonstrar que apenas as 3 primeiras habilidades foram realmente gravadas no banco de dados. 
SELECT * FROM Especie_has_Ability WHERE Especie_id_Especie = 6; 

-- Teste do trigger 3

-- VISUALIZAÇÃO DO ANTES

-- Verificando as habilidades associadas à espécie 1 (Bulbasaur)
SELECT * FROM Especie_has_Ability WHERE Especie_id_Especie = 1;

-- Verificando se há algum Pokémon na tabela Individual com dados parecidos
SELECT idPokemon, apelido, Especie_id_Especie, Ability_id_Ability FROM Individual WHERE Especie_id_Especie = 1;

-- OPERAÇÃO QUE ATIVA O TRIGGER 

-- Teste A: Tentando inserir uma habilidade inválida para a espécie 1
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestFalha', 'M', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 8); -- 8 é uma habilidade (Run Away) que a espécie 1 não tem

-- Teste B: Inserindo um Pokémon com uma habilidade válida
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSucesso', 'F', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1); -- 1 é uma habilidade válida (Overgrow)

-- VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, Especie_id_Especie, Ability_id_Ability FROM Individual WHERE Especie_id_Especie = 1;

-- Teste do trigger 4

-- VISUALIZAÇÃO DO ANTES
-- Cria um indivíduo de teste da espécie 1 (Bulbasaur)
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TesteMovimento', 'M', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

SET @id_teste_movimento = LAST_INSERT_ID();

-- Verifica quais movimentos o indivíduo possui equipados atualmente
SELECT * FROM Individual_has_Movimentos WHERE Individual_idIndividual = @id_teste_movimento;


-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de ensinar Terremoto (ID 89) para Bulbasaur
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_movimento, 89);


-- Teste B: Tentativa de ensinar um movimento válido 
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_movimento, 33);


-- VISUALIZAÇÃO DO DEPOIS
SELECT * FROM Individual_has_Movimentos WHERE Individual_idIndividual = @id_teste_movimento;

-- Teste do trigger 5

-- VISUALIZAÇÃO DO ANTES 
-- Cria um indivíduo de teste da espécie 1 (Bulbasaur)
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TesteQuatroMoves', 'M', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);

SET @id_teste_quatro_moves = LAST_INSERT_ID();

-- Verifica se o indivíduo possui algum movimento associado
SELECT * FROM Individual_has_Movimentos WHERE Individual_idIndividual = @id_teste_quatro_moves; 

-- OPERAÇÃO QUE ATIVA O TRIGGER 
-- Inserindo 4 movimentos válidos
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_quatro_moves, 33);
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_quatro_moves, 39);
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_quatro_moves, 22);
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_quatro_moves, 71);

-- TENTATIVA DE INSERIR O 5º MOVIMENTO 
INSERT INTO Individual_has_Movimentos (Individual_idIndividual, Movimentos_id_Movimentos) VALUES (@id_teste_quatro_moves, 73);


-- VISUALIZAÇÃO DO DEPOIS
-- Executa o SELECT novamente para comprovar que o banco barrou o 5º movimento
SELECT * FROM Individual_has_Movimentos WHERE Individual_idIndividual = @id_teste_quatro_moves;

-- Teste do trigger 6

-- VISUALIZAÇÃO DO ANTES
SELECT idPokemon, apelido, iv_HP, iv_Atk, iv_Def FROM Individual;


-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com IV inválido (iv_HP igual a 32)
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVI_Erro', 'M', 5, 32, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- Teste B: Inserção com todos os IVs válido
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVI_Sucesso', 'F', 5, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, iv_HP, iv_Atk, iv_Def FROM Individual WHERE apelido LIKE 'TestVI%';

-- Teste do trigger 7

-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com EV inválido
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVII_Erro', 'M', 50, 31, 31, 31, 31, 31, 31, 255, 0, 0, 0, 0, 0, 1, 1, 1, 1);


-- Teste B: Inserção com EVs válidos
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestVII_Sucesso', 'F', 50, 31, 31, 31, 31, 31, 31, 4, 252, 0, 0, 0, 252, 1, 1, 1, 1);

-- VISUALIZAÇÃO DO DEPOIS
-- Comprova que apenas o Pokémon 'TestVII_Sucesso' foi devidamente guardado
SELECT idPokemon, apelido, ev_HP, ev_Atk FROM Individual WHERE apelido LIKE 'TestVII%';

-- Teste do trigger 8

-- OPERAÇÕES QUE ATIVAM O TRIGGER

-- Teste A: Tentativa de inserção com Soma de EVs inválidas
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSoma_Erro', 'M', 50, 31, 31, 31, 31, 31, 31, 252, 252, 0, 0, 0, 252, 1, 1, 1, 1);


-- Teste B: Inserção com Soma de EVs válida
INSERT INTO Individual (apelido, genero, nivel, iv_HP, iv_Atk, iv_Def, iv_Sp_Atk, iv_Sp_Def, iv_Spd, ev_HP, ev_Atk, ev_Def, ev_Sp_Atk, ev_Sp_Def, ev_Spd, Especie_id_Especie, Natureza_id_Natureza, Pokeball_id_Pokeball, Ability_id_Ability)
VALUES ('TestSoma_Sucesso', 'F', 50, 31, 31, 31, 31, 31, 31, 6, 252, 0, 0, 0, 252, 1, 1, 1, 1);


-- VISUALIZAÇÃO DO DEPOIS
SELECT idPokemon, apelido, (ev_HP + ev_Atk + ev_Def + ev_Sp_Atk + ev_Sp_Def + ev_Spd) AS total_evs 
FROM Individual 
WHERE apelido LIKE 'TestSoma%';

-- Teste do trigger 9

-- OPERAÇÕES QUE ATIVAM O TRIGGER
INSERT INTO Especie_has_Tipagem (Especie_id_Especie, Tipagem_id_Tipagem) VALUES (185, 2);

-- TENTATIVA DE INSERIR O 3º TIPO 
INSERT INTO Especie_has_Tipagem (Especie_id_Especie, Tipagem_id_Tipagem) VALUES (185, 9);


-- VISUALIZAÇÃO INTERMEDIÁRIA
-- Comprova que apenas os 2 primeiros tipos entraram no banco
SELECT * FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185;


-- OPERAÇÕES QUE ATIVAM O TRIGGER (MÍNIMO DE 1)
DELETE FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185 AND Tipagem_id_Tipagem = 2;

-- TENTATIVA DE DELETAR O ÚLTIMO TIPO DA ESPÉCIE
DELETE FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185 AND Tipagem_id_Tipagem = 10;


-- VISUALIZAÇÃO DO DEPOIS
SELECT * FROM Especie_has_Tipagem WHERE Especie_id_Especie = 185;