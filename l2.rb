require_relative "mtu"

# linguagem a^n b^n

# estados não finais
q0 = "fa"
q1 = "faa"
q2 = "faaa"
q3 = "faaaa"

# estado de aceitação
q4 = "fb"

# símbolo branco
branco = "_"

# elementos do alfabeto
a = "sc"
b = "scc"
x = "sccc"
y = "scccc"

# movimentacao do cursor
esq = "e"
dir = "d"

# transições
d1 = "#{q0}#{a}#{q1}#{x}#{dir}"
d2 = "#{q1}#{a}#{q1}#{a}#{dir}"
d3 = "#{q1}#{y}#{q1}#{y}#{dir}"
d4 = "#{q1}#{b}#{q2}#{y}#{esq}"
d5 = "#{q2}#{y}#{q2}#{y}#{esq}"
d6 = "#{q2}#{a}#{q2}#{a}#{esq}"
d7 = "#{q2}#{x}#{q0}#{x}#{dir}"
d8 = "#{q0}#{y}#{q3}#{y}#{dir}"
d9 = "#{q3}#{y}#{q3}#{y}#{dir}"
d10 = "#{q3}#{branco}#{q4}#{branco}#{dir}"

linker = "#{d1}#{d2}#{d3}#{d4}#{d5}#{d6}#{d7}#{d8}#{d9}#{d10}"

# cadeias para teste
cadeia_valida = "#{a}#{a}#{b}#{b}#{branco}"
cadeia_invalida = "#{a}#{b}#{b}#{branco}"

maquina = SimuladorMTU.new(q0, [q4], linker)

puts "--- CADEIA VÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_valida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"

puts "\n--- CADEIA INVÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_invalida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"
