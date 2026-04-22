-- Pergunta 01
SELECT ROUND(SUM(price),2) AS faturamento_total
FROM itens_pedido;

-- Pergunta 02
SELECT ROUND(SUM(price)/COUNT(DISTINCT order_id),2) AS ticket_medio
FROM itens_pedido;

-- Pergunta 03
SELECT
    LEFT(p.order_purchase_timestamp, 7) AS ano_mes,
    ROUND(SUM(i.price), 2) AS faturamento,
    COUNT(DISTINCT p.order_id) AS total_pedidos
FROM pedidos p
JOIN itens_pedido i
    ON p.order_id = i.order_id
WHERE LEFT(p.order_purchase_timestamp, 4) = '2017'
GROUP BY ano_mes
ORDER BY ano_mes;

-- Pergunta 04
SELECT
    pr.product_category_name,
    COUNT(*) AS total_vendas
FROM itens_pedido i
JOIN produtos pr
    ON i.product_id = pr.product_id
WHERE pr.product_category_name IS NOT NULL
GROUP BY pr.product_category_name
ORDER BY total_vendas DESC
LIMIT 10;

-- Pergunta 05
SELECT
    c.customer_state,
    ROUND(SUM(i.price), 2) AS faturamento
FROM pedidos p
JOIN clientes c 
    ON p.customer_id = c.customer_id
JOIN itens_pedido i 
    ON p.order_id = i.order_id
GROUP BY c.customer_state
ORDER BY faturamento DESC;