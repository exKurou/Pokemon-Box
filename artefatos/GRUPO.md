# Artefato 1 - Descrição do Problema

## Integrantes do Grupo
- Maressa Luiza dos Reis Machado - RGA: 202421901046
- Sofia Elluf de Mendonça Chagas - RGA: 202321901041
- João Marcelo Campos Zandona    - RGA: 202321901023

---

## Contexto e Descrição do Sistema

O contexto escolhido para o desenvolvimento deste banco de dados é um **Sistema de Armazenamento de Pokémon (Pokémon Box)**. O objetivo principal do sistema é gerenciar e catalogar tanto as informações universais das espécies de Pokémon (funcionando como uma Pokédex) quanto os dados específicos e únicos de cada Pokémon capturado por um treinador. 

A criação deste banco de dados atende a um pedido e projeto pessoal de *Rose, presidente do conglomerado empresarial **Macro Cosmos*. O sistema tem como objetivo principal garantir total soberania, privacidade e segurança no controle de espécimes, dados de pesquisa e recursos estratégicos associados, operando de forma totalmente isolada das redes públicas e corporativas padrão.

### Principais Requisitos e Restrições do Sistema:

Para que o banco de dados reflita com precisão as mecânicas do universo Pokémon, os seguintes requisitos e regras de negócio foram mapeados:

1. **Dados de Espécie:** O sistema deve catalogar cada espécie de Pokémon (ex: Pikachu, Charizard), registrando seu número na Pokédex, atributos base (Base HP, Attack, Defense, Sp. Attack, Sp. Defense, Speed), peso, altura, e características visuais/classificatórias (Cor, Formato/Shape e Categoria).

2. **Dados do Indivíduo:** O sistema precisa diferenciar a "Espécie" do "Indivíduo". Cada Pokémon capturado é uma entidade única, devendo armazenar seu apelido, gênero (M, F ou N), nível atual, status de raridade (Shiny), se está infectado com Pokérus, e seus atributos individuais numéricos gerados pelo jogo: IVs (Individual Values) e EVs (Effort Values) para cada um dos 6 status principais.

3. **Tipagem e Sistema de Eficácia:**
   Uma espécie pode ter uma ou duas tipagens (Fogo, Água, etc.). O banco deve ser capaz de relacionar essas tipagens para calcular a eficácia de dano (multiplicadores) entre tipos atacantes e defensores.

4. **Movimentos:**
   Deve haver um registro de todos os movimentos do jogo, incluindo poder, precisão, categoria (Físico, Especial, Status), tipo e a quantidade de vezes que pode ser usado (PP). O sistema possui uma restrição importante: enquanto uma *Espécie* pode aprender uma vasta lista de movimentos, um *Pokémon individual* pode estar equipado com apenas um número limitado de movimentos (geralmente até 4) em um dado momento.

5. **Habilidades, Itens e Pokébolas:**
   - **Habilidades:** Uma espécie possui um conjunto de habilidades possíveis, mas o indivíduo capturado só pode ter uma habilidade ativa.
   - **Itens:** O sistema deve permitir que um Pokémon individual segure um item (Held Item).
   - **Pokébolas:** Todo Pokémon individual deve ter o registro de qual Pokébola foi utilizada em sua captura.

6. **Natureza (Nature):**
   Cada Pokémon capturado possui uma Natureza específica. O banco de dados deve registrar qual status essa natureza aumenta e qual ela diminui.

7. **Cruzamento e Evolução:**
   - O sistema deve registrar a qual "Egg Group" (grupo de cruzamento) uma espécie pertence.
   - O banco precisa mapear a cadeia evolutiva, indicando qual é o estágio atual e qual é o próximo estágio de evolução de uma determinada espécie.
