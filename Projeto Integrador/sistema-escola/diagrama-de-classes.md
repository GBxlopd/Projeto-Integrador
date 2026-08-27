# Diagrama de Classes — Sistema de Gestão Escolar

> Diagrama gerado com **Mermaid**. Para visualizar em editores compatíveis, use GitHub, VS Code (com plugin), ou o [Mermaid Live Editor](https://mermaid.live).

```mermaid
classDiagram
    class Pessoa {
        <<abstract>>
        -String nome
        -Date dataNascimento
        -String email
        -String telefone
        +getDadosPessoais() String
    }

    class Endereco {
        -String rua
        -String numero
        -String bairro
        -String cidade
        -String estado
        -String cep
    }

    class Aluno {
        -String numeroMatricula
        -Date dataIngresso
        +matricular() void
        +consultarNotas() List~Nota~
    }

    class Responsavel {
        -String grauParentesco
    }

    class Professor {
        -String registroProfissional
        -String especialidade
        +lecionar() void
    }

    class Departamento {
        -String nome
        -String sigla
    }

    class Curso {
        -String nome
        -String descricao
        -Int cargaHorariaTotal
    }

    class Disciplina {
        -String nome
        -Int cargaHoraria
        -String ementa
    }

    class Turma {
        -String nome
        -Int anoLetivo
        -String turno
    }

    class Matricula {
        -Date dataMatricula
        -String status
        -Boolean ativa
    }

    class Nota {
        -Decimal valor
        -String tipoAvaliacao
        -Date dataLancamento
    }

    Aluno --|> Pessoa
    Professor --|> Pessoa
    Responsavel --|> Pessoa

    Pessoa *-- "1" Endereco : possui
    Aluno --> "1" Responsavel : eh_responsavel
    Aluno --> "1" Curso : cursa
    Professor --> "1" Departamento : pertence
    Curso o-- "0..*" Disciplina : contem
    Disciplina --> "0..*" Turma : gera
    Professor --> "0..*" Turma : leciona
    Turma o-- "0..*" Matricula : recebe
    Aluno --> "0..*" Matricula : possui
    Nota --> "1" Matricula : avalia
```

---

## Descrição das Associações

- **Herança**: `Aluno`, `Professor` e `Responsavel` herdam de `Pessoa` (atributos comuns: nome, e-mail, telefone, endereço).
- **Composição**: `Pessoa` possui exatamente um `Endereco` (`*--`).
- **Associação Aluno → Responsavel**: cada aluno está associado a um responsável legal (N:1).
- **Associação Aluno → Curso**: o aluno está vinculado a um curso (N:1).
- **Associação Professor → Departamento**: o professor pertence a um departamento (N:1).
- **Agregação Curso → Disciplina**: o curso é composto por várias disciplinas (1:N).
- **Associação Disciplina → Turma**: uma disciplina pode gerar várias turmas (1:N).
- **Associação Professor → Turma**: um professor pode lecionar várias turmas (1:N).
- **Agregação Turma → Matricula**: a turma recebe várias matrículas (1:N).
- **Associação Aluno → Matricula**: um aluno pode possuir várias matrículas (1:N).
- **Associação Matricula → Nota**: a nota avalia uma matrícula específica (N:1).
