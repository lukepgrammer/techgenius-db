-- Banco de Dados TechGenius
-- Sistema de Gestão de Funcionários, Cargos, Departamentos e Projetos

-- Tabela DEPARTAMENTO
CREATE TABLE Departamento (
    ID_Departamento SERIAL PRIMARY KEY,
    Nome_departamento VARCHAR(100) NOT NULL,
    Descricao TEXT
);

-- Tabela CARGO
CREATE TABLE Cargo (
    ID_Cargo SERIAL PRIMARY KEY,
    Nome_Cargo VARCHAR(100) NOT NULL,
    ID_Departamento INTEGER NOT NULL,
    FOREIGN KEY (ID_Departamento) REFERENCES Departamento(ID_Departamento)
);

-- Tabela FUNCIONARIO
CREATE TABLE Funcionario (
    ID_funcionario SERIAL PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Data_contratacao DATE NOT NULL,
    ID_Cargo INTEGER NOT NULL,
    FOREIGN KEY (ID_Cargo) REFERENCES Cargo(ID_Cargo)
);

-- Tabela PROJETO
CREATE TABLE Projeto (
    ID_Projeto SERIAL PRIMARY KEY,
    Nome_Proj VARCHAR(100) NOT NULL,
    Tipo VARCHAR(50),
    Data_inicio DATE NOT NULL,
    Data_termino DATE,
    ID_Gerente INTEGER NOT NULL,
    FOREIGN KEY (ID_Gerente) REFERENCES Funcionario(ID_funcionario)
);

-- Tabela associativa FUNCIONARIOPROJETO
CREATE TABLE FuncionarioProjeto (
    ID_funcionario INTEGER NOT NULL,
    ID_Projeto INTEGER NOT NULL,
    Data_Entrada_Projeto DATE NOT NULL,
    Data_Saida_Projeto DATE,
    PRIMARY KEY (ID_funcionario, ID_Projeto),
    FOREIGN KEY (ID_funcionario) REFERENCES Funcionario(ID_funcionario),
    FOREIGN KEY (ID_Projeto) REFERENCES Projeto(ID_Projeto)
);
