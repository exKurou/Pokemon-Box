# Artefato 4 - Definição de Gatilhos (Triggers)

## Objetivo
Este documento explica as regras de negócio implementadas através de gatilhos (triggers) no banco de dados do Sistema de Armazenamento Pokémon. Foram desenvolvidos múltiplos triggers para garantir a integridade dos dados e a fidelidade às mecânicas do universo Pokémon, cobrindo inserções (INSERT) e atualizações (UPDATE).

## Regras de Negócio e Triggers Implementados

O foco principal deste artefato, cumprindo o requisito de realizar operações de seleção em uma ou mais tabelas adicionais para validação, está nas regras de Habilidades e Movimentos (Triggers 2, 3, 4, 5 e 9).

### 1. Limite de Nível (trg_valida_nivel)
*   **Regra:** Um Pokémon não pode ter um nível inferior a 1 ou superior a 100.
*   **Ação:** O trigger verifica o valor da coluna `nivel` na tabela `individual` antes de qualquer inserção ou atualização. Se estiver fora do escopo 1-100, a transação é bloqueada.

### 2. Limite de Habilidades por Espécie (trg_limita_habilidades_especie)
*   **Regra:** No ecossistema do jogo, uma mesma espécie de Pokémon pode ter no máximo 3 habilidades possíveis catalogadas (geralmente duas normais e uma oculta).
*   **Ação:** Antes de associar uma nova habilidade a uma espécie na tabela `Especie_has_Habilidade`, o trigger faz um `SELECT COUNT` para verificar quantas habilidades aquela espécie já possui. Se já existirem 3, a inserção é barrada.

### 3. Validação de Habilidade do Indivíduo (trg_valida_habilidade_individual)
*   **Regra:** Um Pokémon capturado só pode possuir uma habilidade que seja inerente à sua espécie.
*   **Ação:** Antes de inserir ou atualizar um Pokémon na tabela `individual`, o trigger realiza um `SELECT` na tabela `Especie_has_Habilidade`. Ele cruza o ID da espécie com o ID da habilidade fornecida. Se a combinação não existir no catálogo da espécie, o banco retorna um erro, impedindo que um Pokémon tenha uma habilidade impossível para ele.

### 4. Validação de Movimentos do Indivíduo (trg_valida_movimento_pokemon)
*   **Regra:** Um Pokémon só pode aprender movimentos que constem na lista de movimentos que a sua espécie é capaz de aprender.
*   **Ação:** Este trigger envolve a seleção em duas tabelas. Ao tentar inserir um movimento na tabela `Pokemon_has_Movimentos`, ele primeiro faz um `SELECT` na tabela `individual` para descobrir qual é a espécie daquele Pokémon. Em seguida, faz outro `SELECT` na tabela `Especie_has_Moves` para validar se aquele movimento específico pertence ao catálogo da espécie. Se não pertencer, a inserção falha.

### 5. Limite de Movimentos Equipados (trg_limita_movimento_especie)
*   **Regra:** Um Pokémon individual pode ter no máximo 4 movimentos equipados simultaneamente.
*   **Ação:** Antes de inserir um novo registro na tabela `Pokemon_has_Movimentos`, o trigger executa um `SELECT COUNT` para verificar quantos movimentos aquele Pokémon já possui. Se o total for igual ou maior que 4, a tentativa de ensinar o quinto movimento é bloqueada.

### 6. Limite de Individual Values - IV (trg_valida_iv)
*   **Regra:** A genética de um Pokémon (IV) para qualquer um dos seus 6 atributos básicos (HP, Atk, Def, Sp.Atk, Sp.Def, Spd) deve ser um valor exato entre 0 e 31.
*   **Ação:** Verifica os valores submetidos para as colunas de IV na tabela `individual` durante INSERT ou UPDATE, cancelando a operação se qualquer um deles extrapolar a margem 0-31.

### 7. Limite Individual de Effort Values - EV (trg_valida_ev)
*   **Regra:** O treinamento de um Pokémon (EV) em um atributo específico não pode passar de 252 pontos, nem ser menor que 0.
*   **Ação:** Valida os dados submetidos para as colunas de EV na tabela `individual` durante INSERT ou UPDATE, impedindo valores fora do intervalo 0-252.

### 8. Limite Total de Effort Values - EV (trg_valida_ev_total)
*   **Regra:** A soma total de todos os EVs distribuídos nos 6 atributos de um único Pokémon não pode ultrapassar 510 pontos.
*   **Ação:** Soma os valores de `ev_HP`, `ev_Atk`, `ev_Def`, `ev_Sp_Atk`, `ev_Sp_Def` e `ev_Spd` antes de registrar no banco. Se a soma for superior a 510, emite um erro de validação.

### 9. Regra de Tipagem Mínima e Máxima (trg_limita_tipagem)
*   **Regra:** Toda espécie de Pokémon deve ter no mínimo 1 tipo e no máximo 2 tipos (ex: Fogo, ou Fogo e Voador).
*   **Ação:** Utiliza dois triggers na tabela `Especie_has_Tipagem`. O trigger de INSERT usa um `SELECT COUNT` para barrar a inserção de um terceiro tipo. O trigger de DELETE usa um `SELECT COUNT` para impedir que o último tipo de uma espécie seja apagado, garantindo que nenhuma espécie fique sem tipagem.