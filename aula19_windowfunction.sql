--Quanto cada cliente transacionou por dia

WITH
tb_cliente_dia  AS(
    SELECT IdCliente,
        substr(DtCriacao, 1, 10) AS dtDia,
        count(DISTINCT IdTransacao) AS qtdTransacoes
    FROM transacoes
        WHERE DtCriacao >= '2025-08-25'
        AND DtCriacao < '2025-08-30'
    GROUP BY IdCliente, dtDia
)

SELECT *,
    sum(qtdTransacoes) OVER (PARTITION BY idCliente ORDER BY dtDia) AS Acumulado
FROM tb_cliente_dia