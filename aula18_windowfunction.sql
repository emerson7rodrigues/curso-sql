--
WITH
tb_sumario_dias AS(
    SELECT 
     substr(DtCriacao, 1, 10) AS dtDia,
     count(DISTINCT IdTransacao) AS qtdTransacoes
   
    FROM transacoes
    WHERE DtCriacao >= '2025-08-25'
    AND DtCriacao < '2025-08-30'
    GROUP BY dtDia
    ORDER BY dtDia
)

--Acumulado
SELECT *,
    sum(qtdTransacoes) OVER (ORDER BY dtDia) AS Acumulado
FROM tb_sumario_dias