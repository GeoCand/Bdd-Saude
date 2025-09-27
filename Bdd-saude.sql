-- Criação das tabelas e banco

CREATE DATABASE IF NOT EXISTS bdd_saude;

USE bdd_saude;

CREATE TABLE pessoas (
	cpf CHAR(11) PRIMARY KEY,
	idade int,
	data_nascimento DATE,
	sexo ENUM('M','F','O'),
	telefone VARCHAR(30),
	email VARCHAR(250),
	nome VARCHAR(250)
);

CREATE TABLE instituicao ( 
CNES INT PRIMARY KEY,
nome VARCHAR(250),
cidade VARCHAR(250),
endereco VARCHAR(250),
telefone VARCHAR(30)
);

CREATE TABLE fabricante (
	id INT PRIMARY KEY,
	nome_fabricante VARCHAR(250),
	cidade VARCHAR(250),
	endereco VARCHAR(250),
	telefone VARCHAR(30)
);

CREATE TABLE especialidade (
	area VARCHAR(250) PRIMARY KEY
);

CREATE TABLE medico (
	crm VARCHAR(20) PRIMARY KEY,
	cpf CHAR(11) UNIQUE NOT NULL,
    FOREIGN KEY (cpf) REFERENCES pessoas(cpf)
);

CREATE TABLE paciente (
	cpf CHAR(11) PRIMARY KEY,
	plano VARCHAR(250),
	convenio VARCHAR(250),
    CNES_instituicao INT,
	FOREIGN KEY (cpf) REFERENCES pessoas(cpf),
	FOREIGN KEY (CNES_instituicao) REFERENCES instituicao(CNES)
);

CREATE TABLE medicamento (
	id INT PRIMARY KEY,
	nome_remedio VARCHAR(250),
	marca_fabricante VARCHAR(250),
	id_fabricante INT NOT NULL,
	FOREIGN KEY (id_fabricante) REFERENCES fabricante(id)
);

CREATE TABLE prescricao (
	id INT PRIMARY KEY,
	cpf_paciente CHAR(11) NOT NULL,
	crm_medico VARCHAR(20) NOT NULL,
	id_remedio INT NOT NULL,
    data_prescricao  DATETIME,
    dosagem VARCHAR(200),
	FOREIGN KEY (id_remedio) REFERENCES medicamento(id),
	FOREIGN KEY (cpf_paciente) REFERENCES paciente(cpf),
	FOREIGN KEY (crm_medico) REFERENCES medico(crm)
);

CREATE TABLE consulta (
	id_consulta INT PRIMARY KEY,
	crm_medico VARCHAR(20) NOT NULL,
	cpf_paciente CHAR(11) NOT NULL,
	data_hora DATETIME NOT NULL,
	queixa_paciente TEXT,
	resultado TEXT,
	id_prescricao INT UNIQUE NOT NULL,
	FOREIGN KEY (cpf_paciente) REFERENCES paciente(cpf),
	FOREIGN KEY (crm_medico) REFERENCES medico(crm),
	FOREIGN KEY (id_prescricao) REFERENCES prescricao(id)
);

CREATE TABLE medico_especialidade (
	crm_medico VARCHAR(20) NOT NULL,
	area VARCHAR(250) NOT NULL,
	PRIMARY KEY (crm_medico, area),
	FOREIGN KEY (crm_medico) REFERENCES medico(crm),
	FOREIGN KEY (area) REFERENCES especialidade(area)
);

-- Inserts do banco contendo um select para verificar cada tabela

INSERT INTO pessoas VALUES
	('12345678901', 45, '1980-05-14', 'M', '11999990000', 'joao@email.com', 'João Silva'),
	('23456789012', 38, '1985-08-22', 'F', '11988887777', 'maria@email.com', 'Maria Souza'),
	('34567890123', 50, '1975-03-10', 'M', '11977776666', 'carlos@email.com', 'Carlos Lima'),
	('45678901234', 29, '1996-12-01', 'F', '11966665555', 'ana@email.com', 'Ana Costa'),
	('56789012345', 40, '1983-01-17', 'F', '11955554444', 'fernanda@email.com', 'Fernanda Ribeiro'),
	('67890123456', 33, '1990-11-23', 'M', '11944443333', 'eduardo@email.com', 'Eduardo Menezes'),
	('78901234567', 27, '1998-07-09', 'F', '11933332222', 'patricia@email.com', 'Patrícia Gomes');
    
SELECT * FROM pessoas;

INSERT INTO instituicao VALUES
	(1001, 'Hospital Central', 'São Paulo', 'Rua A, 123', '1133334444'),
	(1002, 'Clínica Vida', 'Campinas', 'Rua B, 456', '1144445555'),
	(1003, 'Hospital São Lucas', 'Santos', 'Av. da Praia, 321', '1323456789');

SELECT * FROM instituicao;

INSERT INTO fabricante VALUES
	(1, 'MedPharma', 'São Paulo', 'Av. Paulista, 1000', '1133221100'),
	(2, 'BioMedic', 'Rio de Janeiro', 'Rua das Flores, 200', '2133221100'),
	(3, 'HealthCorp', 'Belo Horizonte', 'Rua do Sol, 789', '3133445566');

SELECT * FROM fabricante;

INSERT INTO especialidade VALUES
	('Cardiologia'), ('Pediatria'), ('Clínico Geral'), ('Dermatologia'), ('Neurologia');

SELECT * FROM especialidade;

INSERT INTO medico VALUES
	('CRM-SP-12345', '12345678901'),
	('CRM-SP-54321', '34567890123'),
	('CRM-SP-67890', '56789012345'),
	('CRM-RJ-11223', '67890123456');

SELECT * FROM medico;

INSERT INTO paciente VALUES
	('23456789012', 'Plano Ouro', 'Unimed', 1001),
	('45678901234', 'Plano Prata', 'Amil', 1002),
	('78901234567', 'Plano Bronze', 'Bradesco Saúde', 1003);

SELECT * FROM paciente;

INSERT INTO medicamento VALUES
	(1, 'Paracetamol', 'MedPharma', 1),
	(2, 'Ibuprofeno', 'BioMedic', 2),
	(3, 'Amoxicilina', 'HealthCorp', 3),
	(4, 'Dipirona', 'MedPharma', 1);

SELECT * FROM medicamento;

INSERT INTO prescricao VALUES
	(1, '23456789012', 'CRM-SP-12345', 1, '2025-09-20 10:30:00', '500mg 8/8h'),
	(2, '45678901234', 'CRM-SP-54321', 2, '2025-09-21 14:00:00', '400mg 6/6h'),
	(3, '78901234567', 'CRM-SP-67890', 3, '2025-09-22 09:00:00', '500mg 12/12h'),
	(4, '45678901234', 'CRM-RJ-11223', 4, '2025-09-23 11:30:00', '1g 6/6h');

SELECT * FROM prescricao;

INSERT INTO consulta VALUES
	(1, 'CRM-SP-12345', '23456789012', '2025-09-20 10:30:00', 'Dor de cabeça', 'Receitado Paracetamol', 1),
	(2, 'CRM-SP-54321', '45678901234', '2025-09-21 14:00:00', 'Febre e dor no corpo', 'Receitado Ibuprofeno', 2),
	(3, 'CRM-SP-67890', '78901234567', '2025-09-22 09:00:00', 'Infecção de garganta', 'Receitado Amoxicilina', 3),
	(4, 'CRM-RJ-11223', '45678901234', '2025-09-23 11:30:00', 'Dor no corpo', 'Receitado Dipirona', 4);

SELECT * FROM consulta;

INSERT INTO medico_especialidade VALUES
	('CRM-SP-12345', 'Clínico Geral'),
	('CRM-SP-54321', 'Cardiologia'),
	('CRM-SP-67890', 'Dermatologia'),
	('CRM-RJ-11223', 'Neurologia');

SELECT * FROM medico_especialidade;
    
-- Atualização de dados com o UPDATE

UPDATE pessoas SET telefone = '11912345678' 
WHERE cpf = '23456789012';

UPDATE pessoas SET email = 'joao.silva@novohospital.com' 
WHERE cpf = '12345678901';

UPDATE pessoas SET data_nascimento = '1980-05-15', idade = 45 
WHERE cpf = '12345678901';

SELECT * FROM pessoas;

UPDATE instituicao SET endereco = 'Av. Nova Endereço, 999', telefone = '1133339999' 
WHERE CNES = 1001;

UPDATE instituicao SET cidade = 'São Paulo' WHERE CNES = 1002;

SELECT * FROM instituicao;

UPDATE pessoas p
JOIN medico m ON p.cpf = m.cpf SET p.email = CONCAT(REPLACE(LOWER(p.nome), ' ', '.'), '@clinica.com')
WHERE m.crm IS NOT NULL;

SELECT * FROM pessoas;

UPDATE paciente p SET p.plano = 'Plano Hospitalar Premium'
WHERE p.CNES_instituicao = (SELECT CNES FROM instituicao WHERE nome = 'Hospital Central');

SELECT * FROM paciente;

-- Selects especificos para o banco

SELECT * FROM paciente WHERE plano = 'Plano Prata';

SELECT * FROM consulta WHERE data_hora BETWEEN '2025-09-01' AND '2025-09-30';

SELECT * FROM consulta ORDER BY data_hora DESC;

SELECT nome, idade FROM pessoas ORDER BY idade DESC;

SELECT 
    m.crm,
    p.nome,
    p.telefone,
    p.email,
    GROUP_CONCAT(me.area SEPARATOR ', ') as especialidades
FROM medico m
JOIN pessoas p ON m.cpf = p.cpf LEFT JOIN medico_especialidade me ON m.crm = me.crm_medico
GROUP BY m.crm, p.nome, p.telefone, p.email;

SELECT 
    e.area as especialidade,
    COUNT(me.crm_medico) as total_medicos
FROM especialidade e
LEFT JOIN medico_especialidade me ON e.area = me.area
GROUP BY e.area ORDER BY total_medicos DESC;

SELECT 
    m.nome_remedio,
    COUNT(p.id) as total_prescricoes
FROM medicamento m
JOIN prescricao p ON m.id = p.id_remedio
GROUP BY m.nome_remedio ORDER BY total_prescricoes DESC;
