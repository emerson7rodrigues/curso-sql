--5. Quantidade de transações Acumuladas ao longo do tempo (DIARIO)?

WITH
tb_transacoes_dia  AS(
    SELECT substr(DtCriacao, 1, 10) AS dtDia,
        count(IdTransacao) as qtdTransacoes
    FROM transacoes
    GROUP BY dtDia
    ORDER BY dtDia
),

tb_transacoes_acm AS(
    SELECT *,
        sum(qtdTransacoes) OVER(ORDER BY dtDia) AS Acumulado
    FROM tb_transacoes_dia
)

SELECT * 
-- FROM tb_transacoes_acm
-- WHERE Acumulado >= 100000
-- ORDER BY Acumulado
-- LIMIT 1
FROM tb_transacoes_acm
