require_relative "mtu"

# linguagem a*b*

## estados não finais 
q0 = "fa"
q1 = "faa"

## estados finais
q2 = "fb"

# símbolo branco
branco = "_"

# elementos do alfabeto
a = "sc"
b = "scc"

# movimentacao do cursor
esq = "e"
dir = "d"

# transições
d1 = "#{q0}#{a}#{q0}#{a}#{dir}"
d2 = "#{q0}#{b}#{q1}#{b}#{dir}"
d3 = "#{q0}#{branco}#{q2}#{branco}#{dir}"
d4 = "#{q1}#{b}#{q1}#{b}#{dir}"
d5 = "#{q1}#{branco}#{q2}#{branco}#{dir}"

linker = "#{d1}#{d2}#{d3}#{d4}#{d5}"

# cadeias para teste
cadeia_valida = "#{a}#{a}#{b}#{b}#{branco}"
cadeia_invalida = "#{b}#{a}#{branco}"

maquina = SimuladorMTU.new(q0, [q2], linker)

puts "--- CADEIA VÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_valida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"

puts "\n--- CADEIA INVÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_invalida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"
