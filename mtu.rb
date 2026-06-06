  class SimuladorMTU
    def initialize(estado_inicial, estados_aceitacao, regras)
      @fita = []
      @cursor = 0
      @estado_inicial = estado_inicial
      @estados_aceitacao = estados_aceitacao
      @regras = separar_simbolos(regras)
    end

    def iniciar_simulacao(entrada)
      @fita = separar_simbolos(entrada)
      @estado = @estado_inicial
      @cursor = 0

      simulacao_ativa = true
      while simulacao_ativa
        if @cursor >= @fita.length
          @fita.push("_")
        end

        if @cursor < 0
          @fita.unshift("_")
          @cursor = 0
        end

        simbolo_leitura = @fita[@cursor]
        simbolo_escrita = ""
        proximo_estado = ""
        movimento = ""

        @regras.each_slice(5) do |estado_regra, simbolo_regra, prox_estado, esc, mov|
          if estado_regra == @estado && simbolo_regra == simbolo_leitura
            proximo_estado = prox_estado
            simbolo_escrita = esc
            movimento = mov
          end
        end

        if proximo_estado.length > 0
          @estado = proximo_estado
          @fita[@cursor] = simbolo_escrita

          if movimento == "d"
            @cursor += 1
          else
            @cursor -= 1
          end
        else
          simulacao_ativa = false
        end
      end

      @estados_aceitacao.include?(@estado)
    end

    def fita
      @fita
    end

    def cursor
      @cursor
    end

    def estado
      @estado
    end

    private

    def separar_simbolos(str)
      output = []
      j = 0

      (1...str.length).each do |i|

        is_delimiter = str[i] == "f" || str[i] == "s" || str[i] == "d" || str[i] == "e" || str[i] == "_"
        is_last = (i == str.length - 1)

        if is_delimiter
          output << str[j...i]
          j = i
        end

        if is_last
          output << str[j..i]
        end
      end

      output
    end
  end
