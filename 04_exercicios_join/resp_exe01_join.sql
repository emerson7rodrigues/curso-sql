--1. Quais clientes mais perderam pontos por Lover?
SELECT t2.idCliente,
        sum(t2.QtdePontos) AS TotPontos,
        t3.DescCategoriaProduto

FROM transacao_produto AS t1

LEFT JOIN transacoes AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t1.IdProduto = t3.IdProduto

WHERE t3.DescCategoriaProduto = 'lovers'

GROUP BY t2.idCliente
ORDER BY TotPontos ASC

LIMIT 10