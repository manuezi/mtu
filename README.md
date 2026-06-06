# Simulador de Máquina de Turing Universal (MTU)

Este projeto implementa um simulador de Máquina de Turing Universal em Ruby.

## Estrutura do Projeto

*   **`mtu.rb`**: O arquivo principal do simulador. Ele gerencia a fita, o cursor, os estados e a aplicação das regras de transição.
*   **`l1.rb`**: Script procedural para a linguagem regular $a^*b^*$. Define as regras e executa testes automáticos.
*   **`l2.rb`**: Script procedural para a linguagem livre de contexto $a^nb^n$. Define as regras e executa testes automáticos.
*   **`l3.rb`**: Script procedural para a linguagem sensível ao contexto $a^nb^nc^n$. Define as regras e executa testes automáticos.

## Como Executar

Certifique-se de ter o Ruby instalado em sua máquina. Para rodar qualquer uma das máquinas e ver os testes em funcionamento, execute o comando correspondente no terminal:

```bash
# Para testar a linguagem a*b* (Regular)
ruby l1.rb

# Para testar a linguagem a^nb^n (Livre de Contexto)
ruby l2.rb

# Para testar a linguagem a^nb^nc^n (Sensível ao Contexto)
ruby l3.rb
```

## Como Funcionam os Testes

Cada arquivo de linguagem (`l1.rb`, `l2.rb`, `l3.rb`) é um script autônomo que:
1.  Carrega o motor da MTU.
2.  Define as variáveis de estado e alfabeto.
3.  Monta as regras de transição no formato exigido.
4.  Instancia o `SimuladorMTU`.
5.  Executa uma **Validação Dupla**:
    *   **Cadeia Válida**: Testa uma entrada que pertence à linguagem e deve ser **ACEITA**.
    *   **Cadeia Inválida**: Testa uma entrada propositalmente errada que deve ser **REJEITADA**.

O resultado será exibido no terminal informando o status (ACEITOU/REJEITOU) e o estado final da fita.

## Encoding da Máquina

| Estados internos, não aceitação | “fa”, “faa”, “faaa”, ... |
| Estados de aceitação | “fb”, “fbb", “fbbb”, ... |
| Símbolo da fita | “sc”, “scc”, “sccc”, ... |
| Movimentos do cursor | “d” direita, “e” esquerda |
| Símbolo branco | “_” |
