# UML e Diagramas do Banco de Dados

Este documento apresenta a modelagem de dados desenvolvida para o Sistema de Armazenamento de Pokémon, detalhando as fases de projeto conceitual e lógico. A estruturação seguiu os princípios de normalização para garantir a integridade referencial, evitar redundâncias e prevenir anomalias de inserção, atualização e exclusão.

## 1. Modelo Entidade-Relacionamento (MER)

O Diagrama MER abaixo ilustra a modelagem conceitual do sistema. Nele, identificamos as entidades principais e as regras de negócio que ditam a interação entre elas no ecossistema do jogo. 

A separação clara entre a entidade abstrata **Especie** (que guarda os atributos base e características universais e imutáveis, como Cor, Shape e Categoria) e a entidade **Individual** (que representa o Pokémon único capturado pelo treinador, contendo atributos mutáveis como Nível, IVs, EVs, Natureza e Apelido) foi o pilar desta modelagem. Relacionamentos complexos de cardinalidade N:M, como a capacidade de uma espécie possuir múltiplos movimentos e tipos, também foram mapeados nesta etapa para posterior resolução.

![Diagrama MER](Trabalho%20BD%20-%20Sistema%20de%20Armazenamento%20Pokemon%20MER.png)

---

## 2. Modelo Relacional (MR)

A partir do modelo conceitual, derivamos o Modelo Relacional (MR). Nesta etapa, aplicamos as Formas Normais (1FN, 2FN e 3FN) para estruturar as tabelas físicas do banco de dados e garantir a organização dos dados.

### Principais Decisões de Projeto e Normalização:

* **Resolução de Relacionamentos N:M:** Relacionamentos de muitos-para-muitos no MER foram convertidos em tabelas associativas no esquema lógico. Exemplos incluem `Especie_has_Tipagem`, `Especie_has_Habilidade` e `Pokemon_has_Movimentos`. Estas tabelas utilizam chaves primárias compostas, formadas pelas chaves estrangeiras de suas tabelas de origem.
* **Domínios e Restrições Básicas:** Atributos que possuem um conjunto fechado e conhecido de valores permitidos (como o gênero do indivíduo ou os stats afetados pela Natureza) foram tipados de maneira a restringir entradas inválidas, economizando espaço e garantindo integridade de domínio diretamente no esquema.
* **Dependências Funcionais (3FN):** Garantimos que todos os atributos não-chave dependam exclusivamente e inteiramente da chave primária de sua respectiva tabela, sem dependências transitivas. Por exemplo, os status base de defesa e ataque dependem inteiramente do `id_Especie`, enquanto os atributos de treinamento (IVs e EVs) dependem do `idPokemon` (o indivíduo específico capturado).

![Diagrama MR](Trabalho%20BD%20-%20Sistema%20de%20Armazenamento%20Pokemon%20MR.png)
