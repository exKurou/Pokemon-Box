# Pokémon Box

**Projeto final de Banco de Dados I · Universidade Federal de Mato Grosso (UFMT)**

O Pokémon Box reúne uma **Pokédex** e uma **coleção de Pokémon capturados** em um banco de dados relacional MySQL. A Pokédex registra os tipos, os atributos base e os movimentos que cada espécie pode aprender. A Box guarda o apelido, o nível, a natureza e os movimentos equipados de cada Pokémon.

| Créditos | Nome | GitHub |
| --- | --- | --- |
| Autor | **João Marcelo Campos Zandona** | [@exKurou](https://github.com/exKurou) |
| Coautora | **Maressa Luiza dos Reis Machado** | [@Malu006](https://github.com/Malu006) |

[Como executar](#como-executar) · [Consultas](#consultas) · [Modelagem](#modelagem) · [Visões](#visões) · [Gatilhos](#gatilhos) · [Arquivos do projeto](#arquivos-do-projeto)

## Conteúdo da base

O esquema tem **19 tabelas**, **6 visões** e **15 gatilhos**. Os dados de exemplo cobrem os números **1 a 151** da Pokédex. Algumas formas regionais compartilham o mesmo número, por isso o catálogo tem mais registros do que números distintos.

| Catálogo | Coleção | Dados de batalha |
| --- | --- | --- |
| 187 registros de espécies e formas | 187 Pokémon capturados | 100 movimentos |
| 88 relações de evolução | 9 Pokémon shiny | 127 habilidades |
| 20 tipos cadastrados | 585 movimentos equipados | 25 naturezas |

## Como executar

Para seguir este guia, use o **MySQL 8** com o servidor em execução e o cliente de terminal `mysql`. A conta precisa de permissão para criar o banco `pokemon_box`, definir tabelas, visões e gatilhos e inserir dados.

> [!IMPORTANT]
> Execute a carga inicial uma única vez em um banco vazio. Os scripts usam IDs predefinidos nos relacionamentos. Repetir a carga pode duplicar dados, gerar conflitos de chave e tentar recriar gatilhos existentes.

### 1. Abra a pasta do projeto

```bash
git clone https://github.com/exKurou/Pokemon-Box.git
cd Pokemon-Box
```

Se você baixou o ZIP, extraia os arquivos e abra o terminal na pasta que contém [`run.sql`](./run.sql) e `artefatos/`. O script usa caminhos relativos a essa pasta.

### 2. Conecte-se ao MySQL

Substitua `root` pelo seu usuário, se necessário.

```bash
mysql --default-character-set=utf8mb4 -u root -p
```

<details>
<summary>Alternativa com VS Code e Dev Containers</summary>

Com o Docker em execução e a extensão **Dev Containers** instalada, abra a pasta do projeto no VS Code e execute **Dev Containers: Reopen in Container** pela paleta de comandos. A [configuração do ambiente](./.devcontainer/devcontainer.json) instala o servidor MySQL na criação do contêiner e inicia o serviço a cada abertura.

No terminal do contêiner, conecte-se com `sudo mysql --default-character-set=utf8mb4`. Depois da carga, se usar o SQLTools, altere o banco da [conexão local](./.vscode/settings.json) de `Local` para `pokemon_box` e ajuste as credenciais.

</details>

### 3. Inicialize e confira os dados

No prompt `mysql>`, execute os comandos abaixo. O cliente interpreta `SOURCE` e carrega os quatro scripts na ordem definida em `run.sql`.

```sql
SOURCE run.sql;
USE pokemon_box;

SELECT
    (SELECT COUNT(DISTINCT dex_number) FROM Especie)  AS numeros_dex,
    (SELECT COUNT(*) FROM Especie)                    AS especies_e_formas,
    (SELECT COUNT(*) FROM Individual)                 AS capturas,
    (SELECT COUNT(*) FROM Individual WHERE shiny = 1) AS shinies;
```

| numeros_dex | especies_e_formas | capturas | shinies |
| ---: | ---: | ---: | ---: |
| 151 | 187 | 187 | 9 |

Nas próximas conexões, basta selecionar o banco com `USE pokemon_box;`.

## Consultas

### O que muda entre as duas formas de Raichu?

Raichu e sua forma de Alola (`Raichu-AF`) compartilham o número 26 da Pokédex. Para distinguir as duas formas, a consulta cruza as visões pelo nome único de cada uma.

```sql
SELECT p.`Nº Dex`, p.`Espécie`, p.`Tipo(s)`,
       b.`Apelido/Espécie` AS Apelido, b.`Nível`, b.Natureza
FROM v_pokedex_completa AS p
JOIN v_pokemon_treinador AS b ON b.`Espécie` = p.`Espécie`
WHERE p.`Nº Dex` = 26
ORDER BY b.ID;
```

| Nº Dex | Espécie | Tipo(s) | Apelido | Nível | Natureza |
| ---: | --- | --- | --- | ---: | --- |
| 26 | Raichu | Electric | RaichuKanto | 50 | Timid |
| 26 | Raichu-AF | Electric / Psychic | RaichuAlol | 48 | Calm |

### Como o Pikachu evolui para cada forma?

A tabela `Evolution` referencia `Especie` duas vezes. Uma referência identifica a espécie de origem e a outra identifica a evolução.

```sql
SELECT origem.nome_Especie AS origem,
       destino.nome_Especie AS evolucao,
       ev.evolution_method AS metodo
FROM Evolution AS ev
JOIN Especie AS origem ON origem.id_Especie = ev.estagio_atual
JOIN Especie AS destino ON destino.id_Especie = ev.proximo_estagio
WHERE origem.nome_Especie = 'Pikachu'
ORDER BY destino.id_Especie;
```

| Origem | Evolução | Método |
| --- | --- | --- |
| Pikachu | Raichu | Usar Thunder Stone |
| Pikachu | Raichu-AF | Usar Thunder Stone na região de Alola |

### Quais são os cinco Pokémon shiny de maior nível?

```sql
SELECT `Apelido/Espécie`, `Espécie`, `Nível`, Natureza
FROM v_pokemon_treinador
WHERE Shiny = 'Sim'
ORDER BY `Nível` DESC, ID
LIMIT 5;
```

## Modelagem

A tabela `Especie` guarda o que todos os Pokémon de uma forma têm em comum. Cada linha de `Individual` representa uma captura e aponta para a espécie por meio de `Especie_id_Especie`. Assim, dois Pikachu podem ter níveis, habilidades e treinos diferentes sem duplicar a ficha da espécie.

| Pergunta | Onde consultar |
| --- | --- |
| Quais são os tipos e as habilidades possíveis da espécie? | `Especie_has_Tipagem` e `Especie_has_Ability` |
| Quais golpes a espécie pode aprender? | `Especie_has_Movimentos` |
| Quais golpes a captura tem equipados? | `Individual_has_Movimentos` |
| Como consultar a natureza, a Pokébola, a habilidade ativa e o item de um Pokémon? | `Individual` em conjunto com `Natureza`, `Pokeball`, `Ability` e `Held_Item` |
| Quais são os grupos de reprodução e as evoluções da espécie? | `Especie_has_Egg_Group` e `Evolution` |

<details>
<summary>Ver o modelo entidade-relacionamento (MER)</summary>

![Modelo conceitual com as entidades e os relacionamentos do Pokémon Box](./artefatos/inicializar/Trabalho%20BD%20-%20Sistema%20de%20Armazenamento%20Pokemon%20MER.png)

</details>

<details>
<summary>Ver o modelo relacional (MR)</summary>

![Modelo relacional com as tabelas, chaves e ligações do Pokémon Box](./artefatos/inicializar/Trabalho%20BD%20-%20Sistema%20de%20Armazenamento%20Pokemon%20MR.png)

</details>

## Visões

As visões permitem consultar a coleção sem repetir as junções e os cálculos. Os **IVs** são os valores individuais de cada atributo. Os **EVs** representam os pontos de treinamento distribuídos entre os seis atributos.

| Visão | O que retorna |
| --- | --- |
| `v_pokedex_completa` | Número, espécie, tipos, HP, ataque e defesa base, peso e altura. |
| `v_pokemon_treinador` | Apelido, espécie, nível, indicador de shiny e natureza. Se o apelido estiver vazio, a visão exibe o nome da espécie. |
| `v_atributos_reais` | HP, ataque, defesa, ataque especial, defesa especial e velocidade calculados com nível, atributos base, IVs e EVs. O cálculo atual não aplica os modificadores de natureza. |
| `v_resumo_competitivo` | Pokémon com 31 nos seis IVs ou exatamente 510 EVs no total. |
| `v_pokemon_por_especie` | Uma linha por captura com nome, espécie, nível, gênero e indicador de shiny. |
| `v_fraquezas_pokemon` | Multiplicador de dano de cada tipo atacante contra um ou dois tipos defensores, conforme a tabela `Eficacia`. |

<details>
<summary>Por que a visão de fraquezas começa vazia? Veja um exemplo com Charizard.</summary>

A tabela `Eficacia` fica vazia após a carga inicial. Para ver como a visão combina dois tipos, o exemplo atribui um fator de 2 aos ataques de `Rock` contra `Fire` e contra `Flying`. Execute o bloco em uma base recém-criada com tabelas InnoDB. Mantenha a mesma sessão até o `ROLLBACK`, que desfaz as duas inserções.

```sql
START TRANSACTION;

INSERT INTO Eficacia (id_Tipo_Atacante, id_Tipo_Defensor, multiplicador)
SELECT a.id_Tipagem, d.id_Tipagem, 2.00
FROM Tipagem AS a
CROSS JOIN Tipagem AS d
WHERE a.nome_Tipagem = 'Rock'
  AND d.nome_Tipagem IN ('Fire', 'Flying');

SELECT `Espécie`, Tipo_Atacante, Multiplicador_Dano
FROM v_fraquezas_pokemon
WHERE `Espécie` = 'Charizard' AND Tipo_Atacante = 'Rock';

ROLLBACK;
```

O resultado esperado é **4×**, produto dos dois multiplicadores de **2×**.

</details>

## Gatilhos

Os 15 gatilhos implementam nove regras de negócio. Algumas regras têm um gatilho para inserção e outro para atualização.

| Dado | Regra |
| --- | --- |
| Nível | De 1 a 100. |
| IVs | De 0 a 31 por atributo. |
| EVs | De 0 a 252 por atributo, com limite total de 510. |
| Habilidades | Até três por espécie. A habilidade ativa deve pertencer à espécie da captura. |
| Movimentos | Até quatro equipados por captura, com validação do repertório da espécie. |
| Tipos | A inserção de um terceiro tipo e a exclusão do último tipo são bloqueadas. |

Para testar o limite de nível, execute cada comando separadamente no cliente MySQL. O `UPDATE` deve gerar o erro `SQLSTATE 45000` e o nível de Bulba deve continuar em 5.

```sql
START TRANSACTION;
UPDATE Individual SET nivel = 101 WHERE idIndividual = 1;
SELECT apelido, nivel FROM Individual WHERE idIndividual = 1;
ROLLBACK;
```

> [!NOTE]
> Os gatilhos são criados **depois** da carga e não validam os registros já inseridos. Por exemplo, o Mew da base inicial soma 512 EVs. Uma atualização desse registro precisa respeitar o limite de 510.
>
> O gatilho `trg_valida_movimento_individual` e algumas consultas do roteiro de testes usam `idPokemon`. A chave de `Individual` no esquema atual é `idIndividual`. Para testar novas associações de movimentos, ajuste essa referência no gatilho antes de criá-lo e nas consultas de teste.

## Arquivos do projeto

O [script principal](./run.sql) executa as quatro etapas abaixo, em sequência.

| Etapa | Script | Função |
| --- | --- | --- |
| 1 | [`1_esquema.sql`](./artefatos/inicializar/1_esquema.sql) | Cria o banco, as tabelas e as chaves. |
| 2 | [`2_popular.sql`](./artefatos/scripts/2_popular.sql) | Insere os dados de exemplo e seus relacionamentos. |
| 3 | [`3_trigger.sql`](./artefatos/scripts/3_trigger.sql) | Cria os gatilhos de validação. |
| 4 | [`4_visao1.sql`](./artefatos/consultas/4_visao1.sql) | Define as seis visões de consulta. |

O [roteiro de testes dos gatilhos](./artefatos/scripts/3_triggerAtivado.sql) fica fora da inicialização. Ele altera dados e inclui operações que devem falhar. Execute os casos separadamente em uma base de teste.

### Documentação da disciplina

- [Descrição do problema e integrantes do grupo](./artefatos/GRUPO.md)
- [Modelagem e normalização](./artefatos/inicializar/1_esquema.md)
- [Regras de negócio dos gatilhos](./artefatos/scripts/3_trigger.md)
- [Objetivos das visões](./artefatos/consultas/4_visao1.md)
