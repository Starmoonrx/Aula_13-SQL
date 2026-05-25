-- 5 funcionários com os maiore salarios: Salario, Cargo, equipe.

SELECT 
    funcionario.id,
    funcionario.salario,
    cargo.nome AS cargo,
    equipe.titulo AS equipe
FROM funcionario
INNER JOIN cargo
    ON funcionario.id_cargo = cargo.id
INNER JOIN equipe
    ON funcionario.id_equipe = equipe.id
ORDER BY funcionario.salario DESC
LIMIT 5;

-- Média salarial por cargo em ordem decrescente

SELECT 
    cargo.nome AS cargo,
    AVG(funcionario.salario) AS media_salarial
FROM funcionario
INNER JOIN cargo
    ON funcionario.id_cargo = cargo.id
GROUP BY cargo.nome
ORDER BY media_salarial DESC;

-- Equipes que não possuem funcionarios 

SELECT 
    equipe.titulo
FROM equipe
LEFT JOIN funcionario
    ON equipe.id = funcionario.id_equipe
WHERE funcionario.id IS NULL;

-- funcionarios sem equipes cadastradas 

SELECT 
    funcionario.id,
    funcionario.salario
FROM funcionario
RIGHT JOIN equipe
    ON funcionario.id_equipe = equipe.id
WHERE equipe.id IS NULL;

-- Crie uma consulta utlizando: join, group by, função de agregação, order by

SELECT 
    equipe.titulo,
    COUNT(funcionario.id) AS total_funcionarios
FROM equipe
LEFT JOIN funcionario
    ON equipe.id = funcionario.id_equipe
GROUP BY equipe.titulo
ORDER BY total_funcionarios DESC;

-- crie uma consulta utilizando: função de string, alias, where.

SELECT 
    UPPER(cargo.nome) AS cargo_maiusculo
FROM cargo
WHERE nome LIKE '%a%';

-- crie uma consulta utilizando: operação aritimetica, operador logico, order by

SELECT 
    id,
    salario,
    salario * 1.10 AS salario_com_aumento
FROM funcionario
WHERE salario > 2000
AND salario < 5000
ORDER BY salario_com_aumento DESC;


USE nome_do_seu_banco; -- troque pelo nome real do seu banco

-- ================================================
-- 1. Equipes com média salarial acima da média geral
-- ================================================
SELECT 
    equipe.titulo AS equipe,
    COUNT(funcionario.id) AS quantidade_funcionarios,
    AVG(funcionario.salario) AS media_salarial,
    MAX(funcionario.salario) AS maior_salario,
    MIN(funcionario.salario) AS menor_salario
FROM equipe
INNER JOIN funcionario
    ON equipe.id = funcionario.id_equipe
GROUP BY equipe.titulo
HAVING AVG(funcionario.salario) > (
    SELECT AVG(salario) FROM funcionario
)
ORDER BY media_salarial DESC;

-- ================================================
-- 2. View: vw_clientes_formatado
-- ================================================
CREATE view vw_clientes_formatado AS (
SELECT 
	UPPER (c.nome) AS cliente, 
    CONCAT (cd.nome, '-' , ed.logradouro, '-',  ed.numero,'-', ed.bairro,'-', ed.complemento, '-',ed.cep ,'-', et.nome) AS endereco
	FROM cliente c
JOIN endereco ed ON c.id_endereco = ed.id
JOIN cidade cd ON ed.id_cidade = cd.id
JOIN estado et ON cd.id_estado = et.id
)




-- ================================================
-- 3. Nome do cliente, nome invertido e tamanho
-- ================================================
SELECT 
    cliente.nome,
    REVERSE(cliente.nome) AS nome_invertido,
    LENGTH(cliente.nome) AS tamanho_nome
FROM cliente
ORDER BY tamanho_nome DESC;

-- ================================================
-- 4. View: vw_total_funcionarios_cargo
-- ================================================
DROP VIEW IF EXISTS vw_total_funcionarios_cargo;

CREATE VIEW vw_total_funcionarios_cargo AS
SELECT 
    cargo.nome AS cargo,
    COUNT(funcionario.id) AS quantidade_funcionarios,
    AVG(funcionario.salario) AS media_salarial
FROM cargo
INNER JOIN funcionario
    ON cargo.id = funcionario.id_cargo
GROUP BY cargo.nome;

SELECT * FROM vw_total_funcionarios_cargo;