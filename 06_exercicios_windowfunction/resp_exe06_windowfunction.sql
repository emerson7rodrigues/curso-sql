--6. Quantidade de usuários cadastrados (absoluto e acumulado) ao longo do

WITH
tb_clientes_dia AS(
    SELECT 
        substr(DtCriacao, 1, 10) AS dtDia,
        count(idCliente) AS qtdCliente
    FROM clientes
    GROUP BY dtDia
)

SELECT *,   
    sum(qtdCliente) OVER(ORDER BY dtDia) AS Acumulado
FROM tb_clientes_dia