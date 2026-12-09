--4. Clientes mais antigos, tem mais frequência de transação?

SELECT t1.idCliente,
        -- substr(t1.DtCriacao, 1, 19) as DataCadastro,
        -- julianday(substr(t1.DtCriacao, 1, 19)) as Tempo,
        -- julianday('now') AS TempoAgora,
        julianday('now') - julianday(substr(t1.DtCriacao, 1, 19)) AS TempoCadastro,
        count(t2.IdTransacao) AS QtdTransacoes
        --t2.DtCriacao

FROM clientes AS t1

LEFT JOIN transacoes AS t2
ON t1.idCliente = t2.idCliente

GROUP BY t1.IdCliente, TempoCadastro