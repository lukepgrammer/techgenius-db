-- Inserção de dados para o sistema TechGenius

-- Inserir Departamentos
INSERT INTO Departamento (Nome_departamento, Descricao) VALUES
('TI', 'Departamento de Tecnologia da Informação'),
('RH', 'Departamento de Recursos Humanos'),
('Marketing', 'Departamento de Marketing e Comunicação'),
('Financeiro', 'Departamento Financeiro e Contábil');

-- Inserir Cargos
INSERT INTO Cargo (Nome_Cargo, ID_Departamento) VALUES
('Desenvolvedor Backend', 1),
('Desenvolvedor Frontend', 1),
('Analista de Sistemas', 1),
('Gerente de TI', 1),
('Analista de RH', 2),
('Recrutador', 2),
('Designer Gráfico', 3),
('Analista de Marketing', 3),
('Contador', 4),
('Analista Financeiro', 4);

-- Inserir Funcionários
INSERT INTO Funcionario (Nome, Email, Data_contratacao, ID_Cargo) VALUES
('João Silva', 'joao.silva@techgenius.com', '2020-03-15', 4),
('Maria Santos', 'maria.santos@techgenius.com', '2021-06-20', 1),
('Pedro Oliveira', 'pedro.oliveira@techgenius.com', '2022-01-10', 2),
('Ana Costa', 'ana.costa@techgenius.com', '2021-11-05', 3),
('Carlos Lima', 'carlos.lima@techgenius.com', '2023-02-28', 5),
('Juliana Pereira', 'juliana.pereira@techgenius.com', '2020-08-12', 7),
('Ricardo Alves', 'ricardo.alves@techgenius.com', '2022-09-15', 9);

-- Inserir Projetos
INSERT INTO Projeto (Nome_Proj, Tipo, Data_inicio, Data_termino, ID_Gerente) VALUES
('Sistema de Gestão Interna', 'Desenvolvimento', '2023-01-15', '2023-06-30', 1),
('Portal do Cliente', 'Desenvolvimento', '2023-03-01', '2023-08-15', 1),
('Campanha Digital Q2', 'Marketing', '2023-04-10', '2023-05-30', 6),
('Otimização Processos RH', 'Organizacional', '2023-02-20', '2023-12-31', 5);

-- Inserir Alocações em Projetos
INSERT INTO FuncionarioProjeto (ID_funcionario, ID_Projeto, Data_Entrada_Projeto, Data_Saida_Projeto) VALUES
(2, 1, '2023-01-15', NULL),
(3, 1, '2023-01-20', NULL),
(4, 1, '2023-02-01', NULL),
(2, 2, '2023-03-01', NULL),
(3, 2, '2023-03-05', NULL),
(6, 3, '2023-04-10', NULL),
(7, 4, '2023-02-20', NULL);
