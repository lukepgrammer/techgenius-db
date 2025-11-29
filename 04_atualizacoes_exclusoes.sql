-- Comandos UPDATE e DELETE para o sistema TechGenius

-- ATUALIZAÇÕES (UPDATE)

-- 1. Atualizar email de um funcionário
UPDATE Funcionario 
SET Email = 'joao.silva.novo@techgenius.com'
WHERE ID_funcionario = 1;

-- 2. Atualizar data de término de um projeto
UPDATE Projeto 
SET Data_termino = '2023-07-15'
WHERE ID_Projeto = 1;

-- 3. Atualizar cargo de um funcionário para promoção
UPDATE Funcionario 
SET ID_Cargo = 3  -- Promovendo para Analista de Sistemas
WHERE ID_funcionario = 2;

-- 4. Atualizar data de saída de um funcionário do projeto
UPDATE FuncionarioProjeto 
SET Data_Saida_Projeto = CURRENT_DATE
WHERE ID_funcionario = 3 AND ID_Projeto = 1;

-- EXCLUSÕES (DELETE)

-- 1. Remover alocação de funcionário em projeto (quando sair do projeto)
DELETE FROM FuncionarioProjeto 
WHERE ID_funcionario = 3 AND ID_Projeto = 2;

-- 2. Excluir projeto cancelado (apenas se não tiver alocações)
-- Primeiro verifique se existem alocações
SELECT COUNT(*) FROM FuncionarioProjeto WHERE ID_Projeto = 4;

-- Se count = 0, então pode excluir:
-- DELETE FROM Projeto WHERE ID_Projeto = 4;

-- 3. Excluir cargo que não é mais utilizado (apenas se não tiver funcionários)
DELETE FROM Cargo 
WHERE ID_Cargo = 10 
AND NOT EXISTS (SELECT 1 FROM Funcionario WHERE ID_Cargo = 10);

-- 4. Limpar alocações finalizadas (com data de saída preenchida)
DELETE FROM FuncionarioProjeto 
WHERE Data_Saida_Projeto IS NOT NULL 
AND Data_Saida_Projeto < CURRENT_DATE - INTERVAL '30 days';
