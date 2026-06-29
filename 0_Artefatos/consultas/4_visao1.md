# Artefato 5 - Criação e Relevância de Visões (Views)

As visões criadas neste artefato têm o objetivo de simplificar consultas complexas, encapsular regras de negócio e melhorar a legibilidade dos dados do Sistema de Armazenamento Pokémon para o usuário final. 

Abaixo, detalhamos a relevância e a necessidade de cada visão implementada:

### 1. `v_pokedex_completa`
*   **Necessidade:** Os dados gerais de uma espécie (status base, tipagem, peso e altura) estão espalhados e normalizados em várias tabelas diferentes (Especie, Tipagem, Especie_has_Tipagem).
*   **Relevância:** Esta view unifica essas informações, concatenando múltiplas tipagens em uma única coluna através do `GROUP_CONCAT`. Ela atua exatamente como a Pokédex do jogo, entregando um catálogo de leitura rápida para o treinador consultar dados base sem precisar escrever JOINs complexos repetidas vezes.

### 2. `v_pokemon_treinador`
*   **Necessidade:** A tabela `individual` (que armazena os Pokémon capturados) possui muitas colunas numéricas de background (IVs, EVs) que poluem a tela quando o usuário só quer ver um resumo da sua "Box".
*   **Relevância:** Funciona como a interface principal do PC do jogador. Ela filtra e cruza os dados com as tabelas de `Especie` e `Natureza` para mostrar apenas o que é visualmente relevante no dia a dia: ID, Apelido, Nível, se é Shiny ou não, e sua Natureza.

### 3. `v_atributos_reais`
*   **Necessidade:** No universo Pokémon, os status reais de um monstro (quanto ele tem de HP ou de Ataque de fato) não são armazenados diretamente no banco de dados. Eles precisam ser calculados em tempo real utilizando os Status Base da Espécie, os IVs, os EVs e o Nível atual do indivíduo.
*   **Relevância:** É a visão mais crucial do sistema. Ela encapsula as fórmulas matemáticas oficiais da franquia. Ao invés do sistema ou do usuário precisarem fazer esses cálculos complexos no backend da aplicação, a view já entrega o valor final processado e pronto para ser usado no cálculo de dano em batalhas.

### 4. `v_resumo_competitivo`
*   **Necessidade:** Jogadores competitivos gastam muito tempo analisando se seus Pokémon possuem a genética perfeita (31 IVs em tudo) ou se já completaram o treinamento (510 EVs distribuídos). Fazer queries manuais para checar essas condições é trabalhoso.
*   **Relevância:** Esta visão funciona como um filtro avançado. Ela cruza dados, aplica condicionais lógicas (`CASE WHEN`) e classifica automaticamente o nível competitivo do Pokémon capturado. Isso poupa tempo do jogador, listando de forma mastigada quais indivíduos estão prontos para torneios.