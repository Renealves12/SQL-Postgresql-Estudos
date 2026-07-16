-- Lista pedidos com nome do usuário e do produto
SELECT u.nome AS cliente, p.nome AS produto, pe.quantidade, p.preco
FROM pedidos pe
JOIN usuarios u ON pe.usuario_id = u.id
JOIN produtos p ON pe.produto_id = p.id;

-- Total gasto por cliente
SELECT u.nome AS cliente, SUM(pe.quantidade * p.preco) AS total_gasto
FROM pedidos pe
JOIN usuarios u ON pe.usuario_id = u.id
JOIN produtos p ON pe.produto_id = p.id
GROUP BY u.nome
ORDER BY total_gasto DESC;

-- Quantidade de pedidos por categoria de produto
SELECT p.categoria, COUNT(*) AS total_pedidos
FROM pedidos pe
JOIN produtos p ON pe.produto_id = p.id
GROUP BY p.categoria;
