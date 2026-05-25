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
