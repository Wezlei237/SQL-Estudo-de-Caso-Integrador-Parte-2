CREATE TABLE Agendamentos (
    ID_agendamento INT PRIMARY KEY,
    ID_paciente INT NOT NULL,
    ID_dentista INT NOT NULL,
    ID_procedimento INT NOT NULL,
    Status VARCHAR(50) NOT NULL CHECK (Status IN ('Agendado','Cancelado','Concluído')),
    Data DATE NOT NULL,

    FOREIGN KEY (ID_paciente) REFERENCES Pacientes(ID_paciente),
    FOREIGN KEY (ID_dentista) REFERENCES Dentistas(ID_dentista),
    FOREIGN KEY (ID_procedimento) REFERENCES Procedimentos(ID_procedimento)
);
CREATE TABLE Carencias (
    ID_carencia INT PRIMARY KEY,
    ID_plano INT NOT NULL,
    ID_procedimento INT NOT NULL,
    Dias INT CHECK (Dias >= 0),

    FOREIGN KEY (ID_plano) REFERENCES Planos(ID_plano),
    FOREIGN KEY (ID_procedimento) REFERENCES Procedimentos(ID_procedimento)
);
CREATE TABLE Dentistas (
    ID_dentista INT PRIMARY KEY,
    Nome VARCHAR(150) NOT NULL,
    CRO VARCHAR(20) NOT NULL UNIQUE,
    Disponibilidade VARCHAR(100)
);
CREATE TABLE Faturas (
    ID_fatura INT PRIMARY KEY,
    ID_agendamento INT NOT NULL UNIQUE,
    ID_paciente INT NOT NULL,
    Valor DECIMAL(10,2) CHECK (Valor >= 0),
    Status VARCHAR(50) NOT NULL CHECK (Status IN ('Pendente','Pago','Cancelado')),
    dataEmissao DATE NOT NULL,

    FOREIGN KEY (ID_agendamento) REFERENCES Agendamentos(ID_agendamento),
    FOREIGN KEY (ID_paciente) REFERENCES Pacientes(ID_paciente)
);
CREATE TABLE Pacientes (
    ID_paciente INT PRIMARY KEY,
    ID_plano INT NOT NULL,
    Nome VARCHAR(150) NOT NULL,
    CPF CHAR(11) NOT NULL UNIQUE,
    dataNascimento DATE NOT NULL,
    Contato VARCHAR(50),
    Endereco VARCHAR(255),

    FOREIGN KEY (ID_plano) REFERENCES Planos(ID_plano)
);
CREATE TABLE Planos (
    ID_plano INT PRIMARY KEY,
    nomePlano VARCHAR(100) NOT NULL,
    Tipo VARCHAR(50) NOT NULL
);
CREATE TABLE Procedimentos (
    ID_procedimento INT PRIMARY KEY,
    Descricao VARCHAR(255) NOT NULL,
    Valor DECIMAL(10,2) CHECK (Valor >= 0),
    Tempo INT CHECK (Tempo > 0)
);
INSERT INTO Agendamentos VALUES
(1, 1, 1, 1, 'Agendado', '2025-01-15'),
(2, 2, 2, 3, 'Concluído', '2025-01-10');

INSERT INTO Carencias VALUES
(1, 1, 3, 90),
(2, 2, 3, 30),
(3, 1, 2, 60);

INSERT INTO Faturas VALUES
(1, 1, 1, 120.00, 'Pendente', '2025-01-15'),
(2, 2, 2, 800.00, 'Pago', '2025-01-10');


INSERT INTO Dentistas VALUES
(1, 'Dr. João Pereira', 'CRO12345', 'Seg a Sex - 08h às 18h'),
(2, 'Dra. Ana Costa', 'CRO98765', 'Seg a Sex - 12h às 20h');


INSERT INTO Pacientes VALUES
(1, 1, 'Carlos Eduardo', '12345678901', '1990-03-10', '61999998888', 'Rua A, 123'),
(2, 2, 'Mariana Silva', '98765432100', '1985-11-22', '61977776666', 'Rua B, 456');


INSERT INTO Planos VALUES
(1, 'Essencial', 'Individual'),
(2, 'Premium', 'Familiar');


INSERT INTO Procedimentos VALUES
(1, 'Limpeza', 120.00, 30),
(2, 'Obturação', 250.00, 45),
(3, 'Canal', 800.00, 90);

SELECT Nome, CPF FROM Pacientes;

SELECT P.Nome, Pl.nomePlano
FROM Pacientes P
JOIN Planos Pl ON P.ID_plano = Pl.ID_plano
WHERE Pl.nomePlano = 'Premium';

SELECT 
    A.ID_agendamento,
    Pac.Nome AS Paciente,
    D.Nome AS Dentista,
    Proc.Descricao AS Procedimento,
    A.Data,
    A.Status
FROM Agendamentos A
JOIN Pacientes Pac ON Pac.ID_paciente = A.ID_paciente
JOIN Dentistas D ON D.ID_dentista = A.ID_dentista
JOIN Procedimentos Proc ON Proc.ID_procedimento = A.ID_procedimento;

SELECT 
    D.Nome,
    COUNT(*) AS Total_Agendamentos
FROM Agendamentos A
JOIN Dentistas D ON D.ID_dentista = A.ID_dentista
GROUP BY D.Nome
ORDER BY Total_Agendamentos DESC;

SELECT 
    F.ID_fatura,
    P.Nome,
    F.Valor,
    F.Status
FROM Faturas F
JOIN Pacientes P ON P.ID_paciente = F.ID_paciente
WHERE F.Status = 'Pendente';

SELECT 
    Pl.nomePlano,
    Pr.Descricao,
    C.Dias AS Carencia_dias
FROM Carencias C
JOIN Planos Pl ON Pl.ID_plano = C.ID_plano
JOIN Procedimentos Pr ON Pr.ID_procedimento = C.ID_procedimento;

