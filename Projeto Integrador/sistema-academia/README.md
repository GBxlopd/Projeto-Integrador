# Sistema de Gestão de Academia

> **Projeto Integrador** — Documentação de Arquitetura
> SGBD: **MySQL** | Diagrama de Classes: **Mermaid** | MER: **DBDiagram.io (DBML)**

---

## 1. Visão Geral

O **Sistema de Gestão de Academia** tem como objetivo gerenciar a operação de uma academia de musculação: cadastro de alunos e instrutores, planos de mensalidade, matrículas, pagamentos, treinos personalizados, exercícios, equipamentos, aulas coletivas e agendamentos.

O sistema permite que a academia controle financeiro, acompanhe a evolução dos alunos e organize a agenda de aulas e treinos.

---

## 2. Requisitos (resumo)

### 2.1 Requisitos Funcionais
- Cadastrar **alunos**, **instrutores**, **planos**, **exercícios** e **equipamentos**.
- Realizar **matrículas** de alunos em planos.
- Registrar **pagamentos** de mensalidades.
- Montar **treinos** personalizados associando exercícios (séries/repeticões).
- Organizar **aulas coletivas** e **agendamentos** de alunos.
- Consultar o histórico de pagamentos e matrículas.

### 2.2 Requisitos Não Funcionais
- Banco de dados relacional **MySQL** com integridade referencial (FOREIGN KEY).
- Campos obrigatórios validados no banco (`NOT NULL`).
- Controle de granularidade por chave primária auto-incrementada.
- Nomenclatura em português para facilitar o domínio.

---

## 3. Arquitetura

O sistema segue uma arquitetura em camadas:

```
┌──────────────────────┐
│   Apresentação (UI)  │
├──────────────────────┤
│      Regras (SRV)    │
├──────────────────────┤
│  Persistência (DAO)  │
├──────────────────────┤
│   Banco (MySQL/DML)  │
└──────────────────────┘
```

- **Apresentação**: telas de cadastro, matrícula, pagamento, treino e agenda.
- **Regras**: validações de matrícula, pagamento, montagem de treino e agendamento.
- **Persistência**: acesso a dados via repositórios.
- **Banco**: modelo relacional implementado em MySQL.

---

## 4. Documentos

| Documento | Arquivo | Descrição |
|---|---|---|
| Diagrama de Classes | [`diagrama-de-classes.md`](./diagrama-de-classes.md) | Modelo de classes com herança e associações |
| MER (DBDiagram.io) | [`mer.md`](./mer.md) | Modelo Entidade-Relacionamento + SQL de criação |
| Script SQL | [`schema.sql`](./schema.sql) | `CREATE TABLE` MySQL |

---

## 5. Entidades Principais

| Entidade | Descrição |
|---|---|
| `Pessoa` (base) | Abstração de `nome`, `email`, `telefone`, `endereco` |
| `Aluno` | Membro da academia |
| `Instrutor` | Profissional de educação física |
| `Endereco` | Dados de endereço de qualquer pessoa |
| `Plano` | Modalidade de mensalidade (mensal, trimestral, anual) |
| `Matricula` | Vínculo aluno ↔ plano |
| `Pagamento` | Cobrança de mensalidade vinculada a uma matrícula |
| `Equipamento` | Aparelho de musculação |
| `Exercicio` | Movimento/treino executado em um equipamento |
| `Treino` | Rotina personalizada para um aluno |
| `TreinoExercicio` | Associação treino ↔ exercício (com séries/repeticões) |
| `Aula` | Aula coletiva ministrada por um instrutor |
| `Agendamento` | Reserva de aluno em uma aula |

---

## 6. Regras de Negócio (resumo)

1. Um **aluno** pode ter apenas **uma** matrícula ativa por vez.
2. Uma **matrícula** está associada a **um** plano.
3. Os **pagamentos** são lançados sobre uma **matrícula**.
4. Um **treino** é montado para **um** aluno por **um** instrutor.
5. O **treino** contém vários **exercícios** (N:N resolvido pela tabela `treino_exercicio`).
6. Um **exercício** pode usar **um** equipamento.
7. Uma **aula** é ministrada por **um** instrutor e pode receber vários **agendamentos**.

---

## 7. Convenções

- Chaves primárias: `id_<entidade>` (auto-incremento).
- Chaves estrangeiras: `id_<entidade_referenciada>`.
- Tipos de data: `DATE`/`TIMESTAMP`; valores monetários: `DECIMAL`.
- Enum de status de matrícula: `ativa`, `inativa`, `cancelada`.

---

> Próximos passos sugeridos: implementar a camada de acesso a dados, definir os endpoints da API e construir as telas de cadastro/consulta.
