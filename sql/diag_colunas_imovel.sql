-- Rodar no pgAdmin (banco painel_ateg): procura colunas de nome do imóvel/propriedade na tabela de origem.
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name = 'acompanhamento_mensal_visitas'
  AND (column_name ILIKE '%imov%' OR column_name ILIKE '%nome%' OR column_name ILIKE '%denomin%' OR column_name ILIKE '%fazenda%'
       OR column_name ILIKE '%sitio%' OR column_name ILIKE '%local%' OR column_name ILIKE '%endereco%' OR column_name ILIKE '%area%')
ORDER BY 1;
