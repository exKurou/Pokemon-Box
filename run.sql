-- 1. Cria a estrutura do banco (Esquema)
source artefatos/inicializar/1_esquema.sql;

-- 2. Insere os dados nas tabelas
source artefatos/scripts/2_popular.sql;

-- 3. Cria as triggers
source artefatos/scripts/3_trigger.sql;

-- 4. Cria as views/consultas
source artefatos/consultas/4_visao1.sql;