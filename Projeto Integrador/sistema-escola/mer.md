# MER + SQL — Sistema de Gestão Escolar

> Este documento contém o **Modelo Entidade-Relacionamento (MER)** em dois formatos:
> 1. **DBML** — importável no [DBDiagram.io](https://dbdiagram.io/);
> 2. **Mermaid** `erDiagram` — visualizável em markdown.
>
> O script SQL completo (MySQL) está em [`schema.sql`](./schema.sql).

---

## 1. Diagrama Entidade-Relacionamento (Mermaid)

```mermaid
erDiagram
    ENDERECO ||--o{ ALUNO : "possui"
    ENDERECO ||--o{ PROFESSOR : "possui"
    ENDERECO ||--o{ RESPONSAVEL : "possui"
    RESPONSAVEL ||--o{ ALUNO : "responsavel por"
    CURSO ||--o{ ALUNO : "matricula"
    CURSO ||--o{ DISCIPLINA : "contem"
    DEPARTAMENTO ||--o{ PROFESSOR : "aloca"
    DISCIPLINA ||--o{ TURMA : "gera"
    PROFESSOR ||--o{ TURMA : "leciona"
    TURMA ||--o{ MATRICULA : "recebe"
    ALUNO ||--o{ MATRICULA : "possui"
    MATRICULA ||--o{ NOTA : "possui"

    ENDERECO {
        int id_endereco PK
        varchar rua
        varchar numero
        varchar bairro
        varchar cidade
        varchar estado
        varchar cep
    }

    RESPONSAVEL {
        int id_responsavel PK
        varchar nome
        varchar email
        varchar telefone
        int id_endereco FK
    }

    ALUNO {
        int id_aluno PK
        varchar nome
        date data_nascimento
        varchar email
        varchar telefone
        int id_endereco FK
        int id_responsavel FK
        int id_curso FK
    }

    PROFESSOR {
        int id_professor PK
        varchar nome
        varchar email
        varchar telefone
        int id_endereco FK
        int id_departamento FK
    }

    DEPARTAMENTO {
        int id_departamento PK
        varchar nome
    }

    CURSO {
        int id_curso PK
        varchar nome
        text descricao
    }

    DISCIPLINA {
        int id_disciplina PK
        varchar nome
        int carga_horaria
        int id_curso FK
    }

    TURMA {
        int id_turma PK
        varchar nome
        year ano_letivo
        int id_disciplina FK
        int id_professor FK
    }

    MATRICULA {
        int id_matricula PK
        date data_matricula
        enum status
        int id_aluno FK
        int id_turma FK
    }

    NOTA {
        int id_nota PK
        decimal valor
        varchar tipo_avaliacao
        int id_matricula FK
    }
```

---

## 2. Modelo Entidade-Relacionamento (DBML — DBDiagram.io)

> Copie o bloco abaixo e cole em [dbdiagram.io](https://dbdiagram.io/) para gerar o diagrama automaticamente.

```dbml
Table endereco {
  id_endereco int [pk, increment]
  rua varchar(100)
  numero varchar(10)
  bairro varchar(50)
  cidade varchar(50)
  estado varchar(2)
  cep varchar(9)
}

Table responsavel {
  id_responsavel int [pk, increment]
  nome varchar(100)
  email varchar(100)
  telefone varchar(20)
  id_endereco int
}

Table aluno {
  id_aluno int [pk, increment]
  nome varchar(100)
  data_nascimento date
  email varchar(100)
  telefone varchar(20)
  id_endereco int
  id_responsavel int
  id_curso int
}

Table professor {
  id_professor int [pk, increment]
  nome varchar(100)
  email varchar(100)
  telefone varchar(20)
  id_endereco int
  id_departamento int
}

Table departamento {
  id_departamento int [pk, increment]
  nome varchar(100)
}

Table curso {
  id_curso int [pk, increment]
  nome varchar(100)
  descricao text
}

Table disciplina {
  id_disciplina int [pk, increment]
  nome varchar(100)
  carga_horaria int
  id_curso int
}

Table turma {
  id_turma int [pk, increment]
  nome varchar(50)
  ano_letivo int
  id_disciplina int
  id_professor int
}

Table matricula {
  id_matricula int [pk, increment]
  data_matricula date
  status varchar(20)
  id_aluno int
  id_turma int
}

Table nota {
  id_nota int [pk, increment]
  valor decimal(5,2)
  tipo_avaliacao varchar(50)
  id_matricula int
}

Ref: responsavel.id_endereco > endereco.id_endereco
Ref: aluno.id_endereco > endereco.id_endereco
Ref: aluno.id_responsavel > responsavel.id_responsavel
Ref: aluno.id_curso > curso.id_curso
Ref: professor.id_endereco > endereco.id_endereco
Ref: professor.id_departamento > departamento.id_departamento
Ref: disciplina.id_curso > curso.id_curso
Ref: turma.id_disciplina > disciplina.id_disciplina
Ref: turma.id_professor > professor.id_professor
Ref: matricula.id_aluno > aluno.id_aluno
Ref: matricula.id_turma > turma.id_turma
Ref: nota.id_matricula > matricula.id_matricula
```

---

## 3. Cardinalidades

| Relação | Origem | Destino | Cardinalidade |
|---|---|---|---|
| Endereço → Aluno | um endereço | vários alunos | 1:N |
| Endereço → Professor | um endereço | vários professores | 1:N |
| Endereço → Responsável | um endereço | vários responsáveis | 1:N |
| Responsável → Aluno | um responsável | vários alunos | 1:N |
| Curso → Aluno | um curso | vários alunos | 1:N |
| Curso → Disciplina | um curso | várias disciplinas | 1:N |
| Departamento → Professor | um departamento | vários professores | 1:N |
| Disciplina → Turma | uma disciplina | várias turmas | 1:N |
| Professor → Turma | um professor | várias turmas | 1:N |
| Turma → Matrícula | uma turma | várias matrículas | 1:N |
| Aluno → Matrícula | um aluno | várias matrículas | 1:N |
| Matrícula → Nota | uma matrícula | várias notas | 1:N |

> **Nota**: todas as relações são **1:N** (um-para-muitos). Não há relacionamento N:N direto neste modelo; os vínculos foram normalizados em tabelas associativas quando necessário.

---

> Script SQL completo: [`schema.sql`](./schema.sql)
