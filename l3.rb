require_relative "mtu"

# linguagem a^n b^n c^n

# estados não finais
q0 = "fa"
q1 = "faa"
q2 = "faaa"
q3 = "faaaa"
q4 = "faaaaa"

# estado de aceitação
q5 = "fb"

# símbolo branco
branco = "_"

# elementos do alfabeto
a = "sc"
b = "scc"
c = "sccc"
x = "scccc"
y = "sccccc"
z = "scccccc"

# movimentacao do cursor
esq = "e"
dir = "d"

# transições
d1 = "#{q0}#{a}#{q1}#{x}#{dir}"
d2 = "#{q1}#{a}#{q1}#{a}#{dir}"
d3 = "#{q1}#{y}#{q1}#{y}#{dir}"
d4 = "#{q1}#{b}#{q2}#{y}#{dir}"
d5 = "#{q2}#{b}#{q2}#{b}#{dir}"
d6 = "#{q2}#{z}#{q2}#{z}#{dir}"
d7 = "#{q2}#{c}#{q3}#{z}#{esq}"
d8 = "#{q3}#{z}#{q3}#{z}#{esq}"
d9 = "#{q3}#{b}#{q3}#{b}#{esq}"
d10 = "#{q3}#{y}#{q3}#{y}#{esq}"
d11 = "#{q3}#{a}#{q3}#{a}#{esq}"
d12 = "#{q3}#{x}#{q0}#{x}#{dir}"
d13 = "#{q0}#{y}#{q4}#{y}#{dir}"
d14 = "#{q4}#{y}#{q4}#{y}#{dir}"
d15 = "#{q4}#{z}#{q4}#{z}#{dir}"
d16 = "#{q4}#{branco}#{q5}#{branco}#{dir}"

linker = "#{d1}#{d2}#{d3}#{d4}#{d5}#{d6}#{d7}#{d8}#{d9}#{d10}#{d11}#{d12}#{d13}#{d14}#{d15}#{d16}"

# cadeias para teste
cadeia_valida = "#{a}#{b}#{c}#{branco}"
cadeia_invalida = "#{a}#{a}#{b}#{c}#{branco}"

maquina = SimuladorMTU.new(q0, [q5], linker)

puts "--- CADEIA VÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_valida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"

puts "\n--- CADEIA INVÁLIDA ---"
aceitou = maquina.iniciar_simulacao(cadeia_invalida)
puts "Resultado: #{aceitou ? 'ACEITOU' : 'REJEITOU'} | Fita: #{maquina.fita.join} | Cursor: #{maquina.cursor} | Estado #{maquina.estado}"
