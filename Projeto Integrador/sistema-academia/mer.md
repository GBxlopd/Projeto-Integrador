# MER + SQL — Sistema de Gestão de Academia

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
    ENDERECO ||--o{ INSTRUTOR : "possui"
    PLANO ||--o{ MATRICULA : "referencia"
    ALUNO ||--o{ MATRICULA : "possui"
    MATRICULA ||--o{ PAGAMENTO : "possui"
    INSTRUTOR ||--o{ TREINO : "elabora"
    ALUNO ||--o{ TREINO : "personalizado_para"
    TREINO ||--o{ TREINO_EXERCICIO : "contem"
    EXERCICIO ||--o{ TREINO_EXERCICIO : "usado_em"
    EQUIPAMENTO ||--o{ EXERCICIO : "utilizado_por"
    INSTRUTOR ||--o{ AULA : "ministra"
    AULA ||--o{ AGENDAMENTO : "recebe"
    ALUNO ||--o{ AGENDAMENTO : "reserva"

    ENDERECO {
        int id_endereco PK
        varchar rua
        varchar numero
        varchar bairro
        varchar cidade
        varchar estado
        varchar cep
    }

    ALUNO {
        int id_aluno PK
        varchar nome
        date data_nascimento
        varchar email
        varchar telefone
        date data_matricula
        varchar objetivo
        int id_endereco FK
        int id_plano FK
        int id_instrutor FK
    }

    INSTRUTOR {
        int id_instrutor PK
        varchar nome
        varchar email
        varchar telefone
        varchar registro_profissional
        varchar especialidade
        int id_endereco FK
    }

    PLANO {
        int id_plano PK
        varchar nome
        decimal mensalidade
        text descricao
        int duracao_meses
    }

    MATRICULA {
        int id_matricula PK
        date data_inicio
        date data_fim
        enum status
        int id_aluno FK
        int id_plano FK
    }

    PAGAMENTO {
        int id_pagamento PK
        decimal valor
        date data_pagamento
        varchar forma_pagamento
        varchar status
        int id_matricula FK
    }

    EQUIPAMENTO {
        int id_equipamento PK
        varchar nome
        varchar fabricante
        int quantidade
    }

    EXERCICIO {
        int id_exercicio PK
        varchar nome
        text descricao
        varchar grupo_muscular
        int id_equipamento FK
    }

    TREINO {
        int id_treino PK
        varchar nome
        text descricao
        date data_criacao
        int id_aluno FK
        int id_instrutor FK
    }

    TREINO_EXERCICIO {
        int id_treino_exercicio PK
        int series
        int repeticoes
        decimal carga
        int id_treino FK
        int id_exercicio FK
    }

    AULA {
        int id_aula PK
        varchar nome
        int capacidade
        varchar horario
        int id_instrutor FK
    }

    AGENDAMENTO {
        int id_agendamento PK
        datetime data_hora
        enum status
        int id_aluno FK
        int id_aula FK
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

Table aluno {
  id_aluno int [pk, increment]
  nome varchar(100)
  data_nascimento date
  email varchar(100)
  telefone varchar(20)
  data_matricula date
  objetivo varchar(100)
  id_endereco int
  id_plano int
  id_instrutor int
}

Table instrutor {
  id_instrutor int [pk, increment]
  nome varchar(100)
  email varchar(100)
  telefone varchar(20)
  registro_profissional varchar(20)
  especialidade varchar(100)
  id_endereco int
}

Table plano {
  id_plano int [pk, increment]
  nome varchar(100)
  mensalidade decimal(10,2)
  descricao text
  duracao_meses int
}

Table matricula {
  id_matricula int [pk, increment]
  data_inicio date
  data_fim date
  status varchar(20)
  id_aluno int
  id_plano int
}

Table pagamento {
  id_pagamento int [pk, increment]
  valor decimal(10,2)
  data_pagamento date
  forma_pagamento varchar(50)
  status varchar(20)
  id_matricula int
}

Table equipamento {
  id_equipamento int [pk, increment]
  nome varchar(100)
  fabricante varchar(100)
  quantidade int
}

Table exercicio {
  id_exercicio int [pk, increment]
  nome varchar(100)
  descricao text
  grupo_muscular varchar(50)
  id_equipamento int
}

Table treino {
  id_treino int [pk, increment]
  nome varchar(100)
  descricao text
  data_criacao date
  id_aluno int
  id_instrutor int
}

Table treino_exercicio {
  id_treino_exercicio int [pk, increment]
  series int
  repeticoes int
  carga decimal(5,2)
  id_treino int
  id_exercicio int
}

Table aula {
  id_aula int [pk, increment]
  nome varchar(100)
  capacidade int
  horario varchar(50)
  id_instrutor int
}

Table agendamento {
  id_agendamento int [pk, increment]
  data_hora datetime
  status varchar(20)
  id_aluno int
  id_aula int
}

Ref: aluno.id_endereco > endereco.id_endereco
Ref: aluno.id_plano > plano.id_plano
Ref: aluno.id_instrutor > instrutor.id_instrutor
Ref: instrutor.id_endereco > endereco.id_endereco
Ref: matricula.id_aluno > aluno.id_aluno
Ref: matricula.id_plano > plano.id_plano
Ref: pagamento.id_matricula > matricula.id_matricula
Ref: exercicio.id_equipamento > equipamento.id_equipamento
Ref: treino.id_aluno > aluno.id_aluno
Ref: treino.id_instrutor > instrutor.id_instrutor
Ref: treino_exercicio.id_treino > treino.id_treino
Ref: treino_exercicio.id_exercicio > exercicio.id_exercicio
Ref: aula.id_instrutor > instrutor.id_instrutor
Ref: agendamento.id_aluno > aluno.id_aluno
Ref: agendamento.id_aula > aula.id_aula
```

---

## 3. Cardinalidades

| Relação | Origem | Destino | Cardinalidade |
|---|---|---|---|
| Endereço → Aluno | um endereço | vários alunos | 1:N |
| Endereço → Instrutor | um endereço | vários instrutores | 1:N |
| Plano → Matrícula | um plano | várias matrículas | 1:N |
| Aluno → Matrícula | um aluno | várias matrículas | 1:N |
| Matrícula → Pagamento | uma matrícula | vários pagamentos | 1:N |
| Instrutor → Treino | um instrutor | vários treinos | 1:N |
| Aluno → Treino | um aluno | vários treinos | 1:N |
| Treino → Treino_Exercício | um treino | vários itens | 1:N |
| Exercício → Treino_Exercício | um exercício | vários itens | 1:N |
| Equipamento → Exercício | um equipamento | vários exercícios | 1:N |
| Instrutor → Aula | um instrutor | várias aulas | 1:N |
| Aula → Agendamento | uma aula | vários agendamentos | 1:N |
| Aluno → Agendamento | um aluno | vários agendamentos | 1:N |

> **Nota**: o relacionamento N:N entre **Treino** e **Exercício** foi normalizado na tabela associativa `treino_exercicio`, que também armazena `series`, `repeticoes` e `carga`.

---

> Script SQL completo: [`schema.sql`](./schema.sql)
