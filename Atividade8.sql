CREATE TABLE departamento (
    codigo INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE cidade (
    codigo INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE cargo (
    codigo INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    salario_base DECIMAL(10,2) NOT NULL
);

CREATE TABLE funcionarios (
    codigo INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    cod_depto INT NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    cod_cidade INT NOT NULL,
    cod_cargo INT NOT NULL,
    CONSTRAINT fk_departamento FOREIGN KEY (cod_depto) REFERENCES departamento(codigo),
    CONSTRAINT fk_cidade FOREIGN KEY (cod_cidade) REFERENCES cidade(codigo),
    CONSTRAINT fk_cargo FOREIGN KEY (cod_cargo) REFERENCES cargo(codigo)
);

INSERT INTO departamento (codigo, nome) VALUES
(1, 'Financeiro'),
(2, 'RH'),
(3, 'TI'),
(4, 'Vendas'),
(5, 'Marketing');

INSERT INTO cidade (codigo, nome) VALUES
(1, 'São Paulo'),
(2, 'Rio de Janeiro'),
(3, 'Belo Horizonte'),
(4, 'Curitiba'),
(5, 'Salvador');

INSERT INTO cargo (codigo, nome, salario_base) VALUES
(1, 'Analista', 2500.00),
(2, 'Gerente', 5000.00),
(3, 'Assistente', 1500.00),
(4, 'Desenvolvedor', 4000.00),
(5, 'Estagiário', 800.00);

INSERT INTO funcionarios
(codigo, nome, telefone, cod_depto, salario, cod_cidade, cod_cargo)
VALUES
(1, 'Carlos Silva', '11999990001', 1, 1200.00, 1, 1),
(2, 'Ana Souza', '21999990002', 2, 900.00, 2, 3),
(3, 'Marcos Lima', '31999990003', 3, 3000.00, 3, 4),
(4, 'Fernanda Alves', '41999990004', 4, 450.00, 4, 5),
(5, 'Juliana Costa', '71999990005', 1, 2000.00, 5, 2);

-- 3) ATUALIZAR SALÁRIO DOS FUNCIONÁRIOS PARA 10% DE AUMENTO

UPDATE funcionarios
SET salario = salario * 1.10;

-- 4) MOSTRAR OS FUNCIONÁRIOS QUE GANHAM MAIS QUE 1000
SELECT *
FROM funcionarios
WHERE salario > 1000;

-- 5) MOSTRAR O NÚMERO DE FUNCIONÁRIOS QUE POSSUEM SALÁRIO MENOR QUE 500
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios
WHERE salario < 500;

-- 6) MOSTRAR A MÉDIA DOS SALÁRIOS DE TODOS OS FUNCIONÁRIOS
SELECT AVG(salario) AS media_salarios
FROM funcionarios;

-- 7) MOSTRAR A MÉDIA DOS SALÁRIOS DOS FUNCIONÁRIOS QUE GANHAM MENOS QUE 1000
SELECT AVG(salario) AS media_salarios
FROM funcionarios
WHERE salario < 1000;

-- 8) RETORNAR O SALÁRIO MÁXIMO DOS FUNCIONÁRIOS
SELECT MAX(salario) AS salario_maximo
FROM funcionarios;

-- 9) RETORNAR O SALÁRIO MÍNIMO DOS FUNCIONÁRIOS
SELECT MIN(salario) AS salario_minimo
FROM funcionarios;

-- 10) CONTAR O NÚMERO DE FUNCIONÁRIOS
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios;

-- 11) MOSTRAR A SOMA DE TODOS OS SALÁRIOS
SELECT SUM(salario) AS soma_salarios
FROM funcionarios;

-- 12) MOSTRAR A SOMA DE TODOS OS SALÁRIOS AGRUPADOS POR DEPARTAMENTO
SELECT d.nome AS departamento,
SUM(f.salario) AS soma_salarios
FROM funcionarios f
INNER JOIN departamento d
ON f.cod_depto = d.codigo
GROUP BY d.nome;

-- 13) LISTAR OS FUNCIONÁRIOS EM ORDEM ALFABÉTICA A/Z
SELECT *
FROM funcionarios
ORDER BY nome ASC;

-- 14) LISTAR OS FUNCIONÁRIOS EM ORDEM ALFABÉTICA Z/A
SELECT *
FROM funcionarios
ORDER BY nome DESC;

-- 15) LISTAR O TOTAL DE TODOS OS FUNCIONÁRIOS QUE POSSUEM SALÁRIO MAIOR QUE 200
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios
WHERE salario > 200;

-- 16) CONTAR TODOS OS FUNCIONÁRIOS QUE POSSUEM SALÁRIO MAIOR QUE 200 E PERTENCEM AO DEPARTAMENTO 1
SELECT COUNT(*) AS total_funcionarios
FROM funcionarios
WHERE salario > 200
AND cod_depto = 1;

-- 17) MOSTRAR O NOME E O SALÁRIO DOS FUNCIONÁRIOS QUE GANHAM MAIS QUE A MÉDIA DE TODOS OS SALÁRIOS
SELECT nome, salario
FROM funcionarios
WHERE salario >
(
    SELECT AVG(salario)
    FROM funcionarios
);