-- Rodar no pgAdmin (banco painel_ateg): mostra as colunas da tabela de origem que falam de propriedade/produtor/nome
-- e quais dessas já existem na tabela pronta (mv_visitas).
SELECT 'origem' AS onde, column_name
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'acompanhamento_mensal_visitas'
  AND (column_name ILIKE '%propried%' OR column_name ILIKE '%produtor%' OR column_name ILIKE '%nome%' OR column_name ILIKE '%fazenda%' OR column_name ILIKE '%sitio%')
UNION ALL
SELECT 'mv_visitas', a.attname::text
FROM pg_attribute a
WHERE a.attrelid = 'public.mv_visitas'::regclass AND NOT a.attisdropped
  AND (a.attname ILIKE '%propried%' OR a.attname ILIKE '%produtor%' OR a.attname ILIKE '%nome%')
ORDER BY 1, 2;
