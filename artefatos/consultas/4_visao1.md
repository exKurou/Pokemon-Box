# Artefato 5 - Criação e Relevância de Visões (Views)

As visões criadas neste artefato têm o objetivo de simplificar consultas complexas, encapsular regras de negócio matemáticas e melhorar a legibilidade dos dados do Sistema de Armazenamento Pokémon para o usuário final, tratando inclusive valores nulos de forma inteligente.

Abaixo, detalhamos a relevância e a necessidade de cada visão implementada:

### 1. `v_pokedex_completa`
*   **Necessidade:** Os dados gerais de uma espécie (status base, tipagem, peso e altura) estão normalizados e espalhados em várias tabelas diferentes (`Especie`, `Tipagem`, `Especie_has_Tipagem`).
*   **Relevância:** Esta view unifica essas informações, concatenando múltiplas tipagens em uma única coluna através do `GROUP_CONCAT`. Ela atua exatamente como a Pokédex do jogo, entregando um catálogo de leitura rápida para consulta de dados base sem exigir múltiplos JOINs da aplicação cliente.

### 2. `v_pokemon_treinador`
*   **Necessidade:** A tabela `individual` (que armazena os Pokémon capturados) possui muitas colunas numéricas de background que poluem a tela quando o usuário precisa apenas de um resumo de sua coleção. Além disso, nem todo Pokémon recebe um apelido no momento da captura.
*   **Relevância:** Funciona como a interface principal da Box do jogador. Ela filtra os dados, cruza com `Especie` e `Natureza`, e implementa uma lógica condicional (`CASE`) para exibir o nome da espécie caso o campo de apelido esteja vazio ou nulo. 

### 3. `v_atributos_reais`
*   **Necessidade:** No universo do jogo, os status reais de um Pokémon em um dado nível não são armazenados diretamente no banco de dados, pois mudam constantemente. Eles precisam ser calculados em tempo real utilizando os Status Base da Espécie, os IVs, os EVs e o Nível atual.
*   **Relevância:** É a visão mais crucial para o motor do jogo. Ela encapsula as fórmulas matemáticas complexas e oficiais da franquia. Em vez do back-end ou front-end precisarem fazer essas contas, o banco de dados já entrega o valor final exato processado.

### 4. `v_resumo_competitivo`
*   **Necessidade:** Jogadores do cenário competitivo gastam tempo analisando se seus Pokémon possuem a genética perfeita (31 IVs em todos os status) ou se já completaram a distribuição de EVs (510 pontos totais).
*   **Relevância:** Funciona como um filtro avançado. Ela cruza dados, aplica condicionais lógicas (`CASE WHEN`) e classifica automaticamente o nível de treinamento do Pokémon. Isso entrega os indivíduos prontos para torneios de forma mastigada e direta.

### 5. `v_pokemon_por_especie`
*   **Necessidade:** Muitas vezes é necessário listar e agrupar os indivíduos capturados com base em suas características mais simples (nível, gênero e se possuem coloração alternativa), descartando informações complexas de atributos e natureza.
*   **Relevância:** Facilita a ordenação e a organização do inventário em interfaces simplificadas, garantindo o tratamento de exibição do apelido de forma padronizada.

### 6. `v_fraquezas_pokemon`
*   **Necessidade:** O sistema de eficácia de tipos em Pokémon é cruzado. Se um Pokémon possui dois tipos, os multiplicadores de dano recebidos interagem entre si (podendo gerar fraquezas de 4x ou resistências de 0.25x). Calcular isso manualmente exige lógica pesada na aplicação.
*   **Relevância:** Esta visão resolve uma das regras de negócio mais intrincadas do sistema de batalhas. Utilizando `LEFT JOIN` e a função `COALESCE`, a view consegue multiplicar a eficácia do tipo 1 pela eficácia do tipo 2. Se o Pokémon for de tipo único, o `COALESCE` garante a multiplicação neutra por 1.0, gerando a tabela completa de fraquezas e resistências do indivíduo de forma automática.