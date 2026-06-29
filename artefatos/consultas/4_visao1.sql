-- 1. VIEW: v_pokedex_completa 

CREATE OR REPLACE VIEW v_pokedex_completa AS
SELECT 
    e.dex_number AS 'Nº Dex',
    e.nome_Especie AS 'Espécie',
    GROUP_CONCAT(t.nome_Tipagem SEPARATOR ' / ') AS 'Tipo(s)',
    e.base_hp AS 'HP Base',
    e.base_atk AS 'Atk Base',
    e.base_def AS 'Def Base',
    e.peso AS 'Peso (kg)',
    e.altura AS 'Altura (m)'
FROM Especie e
INNER JOIN Especie_has_Tipagem eht ON e.id_Especie = eht.Especie_id_Especie
INNER JOIN Tipagem t ON eht.Tipagem_id_Tipagem = t.id_Tipagem
GROUP BY e.id_Especie;

-- 2. VIEW: v_pokemon_treinador

CREATE OR REPLACE VIEW v_pokemon_treinador AS
SELECT 
    i.idPokemon AS 'ID',
    i.apelido AS 'Apelido',
    e.nome_Especie AS 'Espécie',
    i.nivel AS 'Nível',
    IF(i.shiny = 1, 'Sim', 'Não') AS 'Shiny',
    n.nome_Natureza AS 'Natureza'
FROM individual i
INNER JOIN Especie e ON i.Especie_id_Especie = e.id_Especie
INNER JOIN Natureza n ON i.Natureza_id_Natureza = n.id_Natureza;

-- 3. VIEW: v_atributos_reais 

CREATE OR REPLACE VIEW v_atributos_reais AS
SELECT 
    i.idPokemon AS 'ID',
    i.apelido AS 'Apelido',
    e.nome_Especie AS 'Espécie',
    i.nivel AS 'Nível',
    
    -- Fórmula Oficial de HP
    FLOOR(((2 * e.base_hp + i.iv_HP + FLOOR(i.ev_HP / 4)) * i.nivel) / 100) + i.nivel + 10 AS 'HP_Atual',
    
    -- Fórmula Oficial de Ataque (Sem considerar o multiplicador da Natureza ainda)
    FLOOR(((2 * e.base_atk + i.iv_Atk + FLOOR(i.ev_Atk / 4)) * i.nivel) / 100) + 5 AS 'Atk_Atual',
    
    -- Fórmula Oficial de Defesa
    FLOOR(((2 * e.base_def + i.iv_Def + FLOOR(i.ev_Def / 4)) * i.nivel) / 100) + 5 AS 'Def_Atual',
    
    -- Fórmula Oficial de Special Attack
    FLOOR(((2 * e.base_sp_atk + i.iv_Sp_Atk + FLOOR(i.ev_Sp_Atk / 4)) * i.nivel) / 100) + 5 AS 'SpAtk_Atual',
    
    -- Fórmula Oficial de Special Defense
    FLOOR(((2 * e.base_sp_def + i.iv_Sp_Def + FLOOR(i.ev_Sp_Def / 4)) * i.nivel) / 100) + 5 AS 'SpDef_Atual',
    
    FLOOR(((2 * e.base_spd + i.iv_Spd + FLOOR(i.ev_Spd / 4)) * i.nivel) / 100) + 5 AS 'Spd_Atual'
FROM individual i
INNER JOIN Especie e ON i.Especie_id_Especie = e.id_Especie;

-- 4. VIEW: v_resumo_competitivo

CREATE OR REPLACE VIEW v_resumo_competitivo AS
SELECT 
    i.idPokemon AS 'ID',
    i.apelido AS 'Apelido',
    e.nome_Especie AS 'Espécie',
    i.nivel AS 'Nível',
    (i.ev_HP + i.ev_Atk + i.ev_Def + i.ev_Sp_Atk + i.ev_Sp_Def + i.ev_Spd) AS 'Total_EVs',
    CASE 
        WHEN (i.iv_HP = 31 AND i.iv_Atk = 31 AND i.iv_Def = 31 AND i.iv_Sp_Atk = 31 AND i.iv_Sp_Def = 31 AND i.iv_Spd = 31) THEN 'Perfeito (6IV)'
        WHEN (i.ev_HP + i.ev_Atk + i.ev_Def + i.ev_Sp_Atk + i.ev_Sp_Def + i.ev_Spd) = 510 THEN 'Treinamento Máximo (510 EVs)'
        ELSE 'Híbrido Competitivo'
    END AS 'Classificação'
FROM individual i
INNER JOIN Especie e ON i.Especie_id_Especie = e.id_Especie
WHERE (i.iv_HP = 31 AND i.iv_Atk = 31 AND i.iv_Def = 31 AND i.iv_Sp_Atk = 31 AND i.iv_Sp_Def = 31 AND i.iv_Spd = 31)
   OR (i.ev_HP + i.ev_Atk + i.ev_Def + i.ev_Sp_Atk + i.ev_Sp_Def + i.ev_Spd = 510);