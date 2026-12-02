-- =====================================================================
-- PLANILHA DE PROPRIEDADES: localização, projeto, atividade e se está ATIVA ou INATIVA.
-- Rodar no SERVIDOR (banco painel_ateg), no pgAdmin. Depois: botão "Download as CSV" (ou salvar resultado)
-- e abrir no Excel. Uma linha por propriedade x projeto x atividade, com os dados da visita mais recente.
-- Usa public.mv_visitas (tabela pronta). Se ela não existir, troque por public.vw_visitas.
-- =====================================================================
SELECT DISTINCT ON (id_propriedade, projeto, atividade)
       id_propriedade                                   AS "ID propriedade",
       produtor                                         AS "Produtor",
       municipio                                        AS "Município",
       latitude                                         AS "Latitude",
       longitude                                        AS "Longitude",
       projeto                                          AS "Projeto",
       atividade                                        AS "Atividade",
       CASE WHEN upper(COALESCE(status_oficial, status_sisateg)) LIKE 'ATIV%'   THEN 'Ativa'
            WHEN upper(COALESCE(status_oficial, status_sisateg)) LIKE 'INATIV%' THEN 'Inativa'
            ELSE COALESCE(status_oficial, status_sisateg) END AS "Situação",
       vinculo_dt_fim                                   AS "Fim do vínculo",
       vinculo_motivo                                   AS "Motivo da desativação",
       tecnico                                          AS "Técnico",
       supervisor                                       AS "Supervisor",
       dt_visita::date                                  AS "Última visita",
       COUNT(*) OVER (PARTITION BY id_propriedade, projeto, atividade) AS "Visitas"
FROM public.mv_visitas
WHERE id_propriedade IS NOT NULL
ORDER BY id_propriedade, projeto, atividade, dt_visita DESC, id_visita DESC;
