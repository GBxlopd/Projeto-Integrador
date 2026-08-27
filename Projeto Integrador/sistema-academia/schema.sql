-- =============================================================
-- Sistema de Gestão de Academia - Script SQL (MySQL)
-- Documentação de Arquitetura - Projeto Integrador
-- SGBD: MySQL 8+
-- =============================================================

CREATE DATABASE IF NOT EXISTS sistema_academia
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sistema_academia;

-- -------------------------------------------------------------
-- Tabela: endereco
-- -------------------------------------------------------------
CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    rua         VARCHAR(100) NOT NULL,
    numero      VARCHAR(10)  NOT NULL,
    bairro      VARCHAR(50)  NOT NULL,
    cidade      VARCHAR(50)  NOT NULL,
    estado      VARCHAR(2)   NOT NULL,
    cep         VARCHAR(9)   NOT NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: plano
-- -------------------------------------------------------------
CREATE TABLE plano (
    id_plano        INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    mensalidade     DECIMAL(10,2) NOT NULL,
    descricao       TEXT NULL,
    duracao_meses   INT NOT NULL DEFAULT 1,
    UNIQUE KEY uq_plano_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: instrutor
-- -------------------------------------------------------------
CREATE TABLE instrutor (
    id_instrutor          INT AUTO_INCREMENT PRIMARY KEY,
    nome                  VARCHAR(100) NOT NULL,
    email                 VARCHAR(100) NOT NULL UNIQUE,
    telefone              VARCHAR(20)  NULL,
    registro_profissional VARCHAR(20)  NOT NULL UNIQUE,
    especialidade         VARCHAR(100) NULL,
    id_endereco           INT NULL,
    CONSTRAINT fk_instrutor_endereco
        FOREIGN KEY (id_endereco) REFERENCES endereco (id_endereco)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_instrutor_email CHECK (email LIKE '%_@_%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: aluno
-- -------------------------------------------------------------
CREATE TABLE aluno (
    id_aluno        INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    data_nascimento DATE NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    telefone        VARCHAR(20)  NULL,
    data_matricula  DATE NOT NULL,
    objetivo        VARCHAR(100) NULL,
    id_endereco     INT NULL,
    id_plano        INT NULL,
    id_instrutor    INT NULL,
    CONSTRAINT fk_aluno_endereco
        FOREIGN KEY (id_endereco) REFERENCES endereco (id_endereco)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_aluno_plano
        FOREIGN KEY (id_plano) REFERENCES plano (id_plano)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_aluno_instrutor
        FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_aluno_email CHECK (email LIKE '%_@_%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: matricula
-- -------------------------------------------------------------
CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    data_inicio  DATE NOT NULL,
    data_fim     DATE NULL,
    status       ENUM('ativa', 'inativa', 'cancelada') NOT NULL DEFAULT 'ativa',
    id_aluno     INT NOT NULL,
    id_plano     INT NOT NULL,
    CONSTRAINT fk_matricula_aluno
        FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_matricula_plano
        FOREIGN KEY (id_plano) REFERENCES plano (id_plano)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uq_matricula_aluno_plano (id_aluno, id_plano)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: pagamento
-- -------------------------------------------------------------
CREATE TABLE pagamento (
    id_pagamento     INT AUTO_INCREMENT PRIMARY KEY,
    valor            DECIMAL(10,2) NOT NULL,
    data_pagamento   DATE NOT NULL,
    forma_pagamento  VARCHAR(50) NOT NULL,
    status           ENUM('pago', 'pendente', 'atrasado') NOT NULL DEFAULT 'pendente',
    id_matricula     INT NOT NULL,
    CONSTRAINT fk_pagamento_matricula
        FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_pagamento_valor CHECK (valor > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: equipamento
-- -------------------------------------------------------------
CREATE TABLE equipamento (
    id_equipamento INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    fabricante     VARCHAR(100) NULL,
    quantidade     INT NOT NULL DEFAULT 1,
    UNIQUE KEY uq_equipamento_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: exercicio
-- -------------------------------------------------------------
CREATE TABLE exercicio (
    id_exercicio     INT AUTO_INCREMENT PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    descricao        TEXT NULL,
    grupo_muscular   VARCHAR(50)  NULL,
    id_equipamento   INT NULL,
    CONSTRAINT fk_exercicio_equipamento
        FOREIGN KEY (id_equipamento) REFERENCES equipamento (id_equipamento)
        ON DELETE SET NULL ON UPDATE CASCADE,
    UNIQUE KEY uq_exercicio_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: treino
-- -------------------------------------------------------------
CREATE TABLE treino (
    id_treino    INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(100) NOT NULL,
    descricao    TEXT NULL,
    data_criacao DATE NOT NULL,
    id_aluno     INT NOT NULL,
    id_instrutor INT NOT NULL,
    CONSTRAINT fk_treino_aluno
        FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_treino_instrutor
        FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: treino_exercicio (associativa N:N)
-- -------------------------------------------------------------
CREATE TABLE treino_exercicio (
    id_treino_exercicio INT AUTO_INCREMENT PRIMARY KEY,
    series              INT NOT NULL DEFAULT 3,
    repeticoes          INT NOT NULL DEFAULT 12,
    carga               DECIMAL(5,2) NULL,
    id_treino           INT NOT NULL,
    id_exercicio        INT NOT NULL,
    CONSTRAINT fk_treino_exercicio_treino
        FOREIGN KEY (id_treino) REFERENCES treino (id_treino)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_treino_exercicio_exercicio
        FOREIGN KEY (id_exercicio) REFERENCES exercicio (id_exercicio)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uq_treino_exercicio (id_treino, id_exercicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: aula
-- -------------------------------------------------------------
CREATE TABLE aula (
    id_aula       INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    capacidade    INT NOT NULL DEFAULT 20,
    horario       VARCHAR(50)  NOT NULL,
    id_instrutor  INT NOT NULL,
    CONSTRAINT fk_aula_instrutor
        FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uq_aula_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: agendamento
-- -------------------------------------------------------------
CREATE TABLE agendamento (
    id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora      DATETIME NOT NULL,
    status         ENUM('confirmado', 'cancelado', 'realizado') NOT NULL DEFAULT 'confirmado',
    id_aluno       INT NOT NULL,
    id_aula        INT NOT NULL,
    CONSTRAINT fk_agendamento_aluno
        FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_agendamento_aula
        FOREIGN KEY (id_aula) REFERENCES aula (id_aula)
        ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY uq_agendamento_aluno_aula (id_aluno, id_aula)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Índices auxiliares
-- -------------------------------------------------------------
CREATE INDEX idx_aluno_nome         ON aluno (nome);
CREATE INDEX idx_instrutor_nome     ON instrutor (nome);
CREATE INDEX idx_matricula_status   ON matricula (status);
CREATE INDEX idx_pagamento_status   ON pagamento (status);
CREATE INDEX idx_exercicio_grupo    ON exercicio (grupo_muscular);
CREATE INDEX idx_treino_data        ON treino (data_criacao);
CREATE INDEX idx_agendamento_aula   ON agendamento (id_aula);
CREATE INDEX idx_agendamento_data   ON agendamento (data_hora);
