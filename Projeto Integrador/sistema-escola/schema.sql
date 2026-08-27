-- =============================================================
-- Sistema de Gestão Escolar - Script SQL (MySQL)
-- Documentação de Arquitetura - Projeto Integrador
-- SGBD: MySQL 8+
-- =============================================================

CREATE DATABASE IF NOT EXISTS sistema_escola
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sistema_escola;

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
-- Tabela: departamento
-- -------------------------------------------------------------
CREATE TABLE departamento (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nome    VARCHAR(100) NOT NULL,
    sigla   VARCHAR(10)  NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: curso
-- -------------------------------------------------------------
CREATE TABLE curso (
    id_curso        INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    descricao       TEXT NULL,
    carga_horaria_total INT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: responsavel
-- -------------------------------------------------------------
CREATE TABLE responsavel (
    id_responsavel  INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    telefone        VARCHAR(20)  NULL,
    grau_parentesco VARCHAR(50)  NULL,
    id_endereco     INT NULL,
    CONSTRAINT fk_responsavel_endereco
        FOREIGN KEY (id_endereco) REFERENCES endereco (id_endereco)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_responsavel_email CHECK (email LIKE '%_@_%')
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
    numero_matricula VARCHAR(20) NOT NULL UNIQUE,
    data_ingresso   DATE NULL,
    id_endereco     INT NULL,
    id_responsavel  INT NULL,
    id_curso        INT NULL,
    CONSTRAINT fk_aluno_endereco
        FOREIGN KEY (id_endereco) REFERENCES endereco (id_endereco)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_aluno_responsavel
        FOREIGN KEY (id_responsavel) REFERENCES responsavel (id_responsavel)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_aluno_curso
        FOREIGN KEY (id_curso) REFERENCES curso (id_curso)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_aluno_email CHECK (email LIKE '%_@_%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: professor
-- -------------------------------------------------------------
CREATE TABLE professor (
    id_professor        INT AUTO_INCREMENT PRIMARY KEY,
    nome                VARCHAR(100) NOT NULL,
    email               VARCHAR(100) NOT NULL UNIQUE,
    telefone            VARCHAR(20)  NULL,
    registro_profissional VARCHAR(20) NOT NULL UNIQUE,
    especialidade       VARCHAR(100) NULL,
    id_endereco         INT NULL,
    id_departamento     INT NULL,
    CONSTRAINT fk_professor_endereco
        FOREIGN KEY (id_endereco) REFERENCES endereco (id_endereco)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_professor_departamento
        FOREIGN KEY (id_departamento) REFERENCES departamento (id_departamento)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_professor_email CHECK (email LIKE '%_@_%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: disciplina
-- -------------------------------------------------------------
CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    carga_horaria INT NULL,
    ementa        TEXT NULL,
    id_curso      INT NULL,
    CONSTRAINT fk_disciplina_curso
        FOREIGN KEY (id_curso) REFERENCES curso (id_curso)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: turma
-- -------------------------------------------------------------
CREATE TABLE turma (
    id_turma       INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(50) NOT NULL,
    ano_letivo     YEAR NOT NULL,
    turno          VARCHAR(20) NULL,
    id_disciplina  INT NOT NULL,
    id_professor   INT NOT NULL,
    CONSTRAINT fk_turma_disciplina
        FOREIGN KEY (id_disciplina) REFERENCES disciplina (id_disciplina)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_turma_professor
        FOREIGN KEY (id_professor) REFERENCES professor (id_professor)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: matricula
-- -------------------------------------------------------------
CREATE TABLE matricula (
    id_matricula  INT AUTO_INCREMENT PRIMARY KEY,
    data_matricula DATE NOT NULL,
    status        ENUM('ativa', 'transferida', 'concluida') NOT NULL DEFAULT 'ativa',
    id_aluno      INT NOT NULL,
    id_turma      INT NOT NULL,
    CONSTRAINT fk_matricula_aluno
        FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_matricula_turma
        FOREIGN KEY (id_turma) REFERENCES turma (id_turma)
        ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY uq_matricula_aluno_turma (id_aluno, id_turma)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Tabela: nota
-- -------------------------------------------------------------
CREATE TABLE nota (
    id_nota          INT AUTO_INCREMENT PRIMARY KEY,
    valor            DECIMAL(5,2) NOT NULL,
    tipo_avaliacao   VARCHAR(50) NOT NULL,
    data_lancamento  DATE NOT NULL,
    id_matricula     INT NOT NULL,
    CONSTRAINT fk_nota_matricula
        FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_nota_valor CHECK (valor >= 0 AND valor <= 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- Índices auxiliares
-- -------------------------------------------------------------
CREATE INDEX idx_aluno_nome        ON aluno (nome);
CREATE INDEX idx_professor_nome    ON professor (nome);
CREATE INDEX idx_disciplina_nome   ON disciplina (nome);
CREATE INDEX idx_turma_ano_letivo  ON turma (ano_letivo);
CREATE INDEX idx_nota_matricula    ON nota (id_matricula);
CREATE INDEX idx_matricula_status  ON matricula (status);
