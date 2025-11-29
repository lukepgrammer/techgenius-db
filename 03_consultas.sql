-- Consultas para o sistema TechGenius

-- 1. Lista todos os funcionários com seus cargos e departamentos
SELECT 
    f.Nome AS Funcionario,
    f.Email,
    f.Data_contratacao,
    c.Nome_Cargo AS Cargo,
    d.Nome_departamento AS Departamento
FROM Funcionario f
JOIN Cargo c ON f.ID_Cargo = c.ID_Cargo
JOIN Departamento d ON c.ID_Departamento = d.ID_Departamento
ORDER BY d.Nome_departamento, f.Nome;

-- 2. Projetos ativos com seus gerentes
SELECT 
    p.Nome_Proj AS Projeto,
    p.Tipo,
    p.Data_inicio,
    p.Data_termino,
    f.Nome AS Gerente
FROM Projeto p
JOIN Funcionario f ON p.ID_Gerente = f.ID_funcionario
WHERE p.Data_termino IS NULL OR p.Data_termino > CURRENT_DATE
ORDER BY p.Data_inicio DESC;

-- 3. Funcionários alocados em cada projeto
SELECT 
    p.Nome_Proj AS Projeto,
    f.Nome AS Funcionario,
    c.Nome_Cargo AS Cargo,
    fp.Data_Entrada_Projeto,
    fp.Data_Saida_Projeto
FROM FuncionarioProjeto fp
JOIN Funcionario f ON fp.ID_funcionario = f.ID_funcionario
JOIN Projeto p ON fp.ID_Projeto = p.ID_Projeto
JOIN Cargo c ON f.ID_Cargo = c.ID_Cargo
WHERE fp.Data_Saida_Projeto IS NULL
ORDER BY p.Nome_Proj, f.Nome;

-- 4. Contagem de funcionários por departamento
SELECT 
    d.Nome_departamento AS Departamento,
    COUNT(f.ID_funcionario) AS Total_Funcionarios
FROM Departamento d
LEFT JOIN Cargo c ON d.ID_Departamento = c.ID_Departamento
LEFT JOIN Funcionario f ON c.ID_Cargo = f.ID_Cargo
GROUP BY d.Nome_departamento
ORDER BY Total_Funcionarios DESC;

-- 5. Funcionários contratados no último ano
SELECT 
    Nome,
    Email,
    Data_contratacao,
    (SELECT Nome_Cargo FROM Cargo WHERE ID_Cargo = f.ID_Cargo) AS Cargo
FROM Funcionario f
WHERE Data_contratacao >= CURRENT_DATE - INTERVAL '1 year'
ORDER BY Data_contratacao DESC;
