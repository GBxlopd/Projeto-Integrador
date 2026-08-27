# Sistema de Gestão Escolar

> **Projeto Integrador** — Documentação de Arquitetura
> SGBD: **MySQL** | Diagrama de Classes: **Mermaid** | MER: **DBDiagram.io (DBML)**

---

## 1. Visão Geral

O **Sistema de Gestão Escolar** tem como objetivo gerenciar a rotina acadêmica de uma instituição de ensino: cadastro de alunos, professores e responsáveis, organização de cursos, disciplinas, turmas, matrículas e lançamento de notas.

O sistema permite acompanhar a vida escolar do aluno desde a matrícula até a avaliação, garantindo rastreabilidade dos dados pedagógicos e administrativos.

---

## 2. Requisitos (resumo)

### 2.1 Requisitos Funcionais
- Cadastrar, editar e excluir **alunos**, **professores** e **responsáveis**.
- Gerir **endereços** vinculados a pessoas.
- Cadastrar **cursos**, **disciplinas**, **departamentos** e **turmas**.
- Realizar **matrículas** de alunos em turmas.
- Lançar **notas** por matrícula e tipo de avaliação.
- Consultar o histórico de notas por aluno.

### 2.2 Requisitos Não Funcionais
- Banco de dados relacional **MySQL** com integridade referencial (FOREIGN KEY).
- Campos obrigatórios validados no banco (`NOT NULL`).
- Controle de granularidade por chave primária auto-incrementada.
- Nomenclatura em português para facilitar o domínio.

---

## 3. Arquitetura

O sistema segue uma arquitetura em camadas, embora o foco desta documentação seja o **modelo de dados** e o **modelo de classes**:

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

- **Apresentação**: telas de cadastro e consulta (web/desktop).
- **Regras**: validações de matrícula, notas, vínculos aluno/responsável.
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
| `Aluno` | Estudante matriculado, vincula-se a `Responsavel` e `Curso` |
| `Professor` | Docente, vincula-se a `Departamento` e leciona `Turma` |
| `Responsavel` | Responsável legal pelo aluno |
| `Endereco` | Dados de endereço de qualquer pessoa |
| `Departamento` | Unidade organizacional dos professores |
| `Curso` | Agrupamento de disciplinas e alunos |
| `Disciplina` | Componente curricular com carga horária |
| `Turma` | Instância de uma disciplina em um ano letivo |
| `Matricula` | Vínculo aluno ↔ turma |
| `Nota` | Avaliação lançada sobre uma matrícula |

---

## 6. Regras de Negócio (resumo)

1. Um **aluno** está vinculado a **exatamente um** responsável.
2. Um **professor** pertence a **um** departamento.
3. Uma **disciplina** pertence a **um** curso.
4. Uma **turma** é lecionada por **um** professor e pertence a **uma** disciplina.
5. A **matrícula** representa a inscrição de um aluno em uma turma.
6. A **nota** está sempre associada a uma matrícula.

---

## 7. Convenções

- Chaves primárias: `id_<entidade>` (auto-incremento).
- Chaves estrangeiras: `id_<entidade_referenciada>`.
- Tipos de data: `DATE`; valores monetários/notas: `DECIMAL`.
- Enum de status de matrícula: `ativa`, `transferida`, `concluida`.

---

> Próximos passos sugeridos: implementar a camada de acesso a dados, definir os endpoints da API e construir as telas de cadastro/consulta.
