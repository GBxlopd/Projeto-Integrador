# Diagrama de Classes — Sistema de Gestão de Academia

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
        -Date dataMatricula
        -String objetivo
        +matricular() void
        +registrarPagamento() void
    }

    class Instrutor {
        -String registroProfissional
        -String especialidade
        +montarTreino() void
    }

    class Plano {
        -String nome
        -Decimal mensalidade
        -String descricao
        -Int duracaoMeses
    }

    class Matricula {
        -Date dataInicio
        -Date dataFim
        -String status
    }

    class Pagamento {
        -Decimal valor
        -Date dataPagamento
        -String formaPagamento
        -String status
    }

    class Equipamento {
        -String nome
        -String fabricante
        -Int quantidade
    }

    class Exercicio {
        -String nome
        -String descricao
        -String grupoMuscular
    }

    class Treino {
        -String nome
        -String descricao
        -Date dataCriacao
    }

    class TreinoExercicio {
        -Int series
        -Int repeticoes
        -Decimal carga
    }

    class Aula {
        -String nome
        -Int capacidade
        -String horario
    }

    class Agendamento {
        -Date dataHora
        -String status
    }

    Aluno --|> Pessoa
    Instrutor --|> Pessoa

    Pessoa *-- "1" Endereco : possui
    Aluno --> "1" Plano : adere
    Aluno --> "0..*" Matricula : possui
    Matricula --> "1" Plano : referencia
    Matricula o-- "0..*" Pagamento : possui
    Aluno --> "1" Instrutor : acompanhado_por
    Instrutor --> "0..*" Treino : elabora
    Treino --> "1" Aluno : personalizado_para
    Treino o-- "0..*" TreinoExercicio : contem
    TreinoExercicio --> "1" Exercicio : usa
    Exercicio --> "1" Equipamento : utiliza
    Instrutor --> "0..*" Aula : ministra
    Aula o-- "0..*" Agendamento : recebe
    Aluno --> "0..*" Agendamento : reserva
```

---

## Descrição das Associações

- **Herança**: `Aluno` e `Instrutor` herdam de `Pessoa` (atributos comuns: nome, e-mail, telefone, endereço).
- **Composição**: `Pessoa` possui exatamente um `Endereco` (`*--`).
- **Associação Aluno → Plano**: o aluno adere a um plano de mensalidade (N:1).
- **Associação Aluno → Matricula**: um aluno possui várias matrículas (1:N).
- **Associação Matricula → Plano**: cada matrícula referencia um plano (N:1).
- **Agregação Matricula → Pagamento**: a matrícula possui vários pagamentos (1:N).
- **Associação Aluno → Instrutor**: o aluno é acompanhado por um instrutor (N:1).
- **Associação Instrutor → Treino**: o instrutor elabora vários treinos (1:N).
- **Associação Treino → Aluno**: o treino é personalizado para um aluno (N:1).
- **Agregação Treino → TreinoExercicio**: o treino contém vários itens de exercício (1:N).
- **Associação TreinoExercicio → Exercicio**: cada item usa um exercício (N:1).
- **Associação Exercicio → Equipamento**: cada exercício utiliza um equipamento (N:1).
- **Associação Instrutor → Aula**: o instrutor ministra várias aulas (1:N).
- **Agregação Aula → Agendamento**: a aula recebe vários agendamentos (1:N).
- **Associação Aluno → Agendamento**: o aluno reserva vários agendamentos (1:N).
