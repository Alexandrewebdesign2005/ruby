# Em Ruby, listas (arrays) são dinâmicas e criadas usando colchetes.
sistemas = ["", "Windows Server", "Unix", "Linux", "Netware", "Mac OS", "Outro"]

# Cria um array de tamanho 7 preenchido com o número 0.
votos = Array.new(7, 0)
total_votos = 0

# 'puts' é o comando do Ruby para imprimir na tela pulando linha (put string).
puts "--- ENQUETE: MELHOR SISTEMA OPERACIONAL PARA SERVIDORES ---"
puts "1- Windows Server | 2- Unix | 3- Linux | 4- Netware | 5- Mac OS | 6- Outro"
puts "Digite 0 para encerrar a votacao.\n\n"

# 'loop do' cria um laço de repetição infinito (similar ao while True do Python).
loop do
  # 'print' imprime sem pular linha.
  print "Digite o numero do seu voto: "
  
  # gets.chomp pega o texto digitado (removendo a quebra de linha do Enter).
  # .to_i converte esse texto para inteiro (to integer).
  voto_atual = gets.chomp.to_i
  
  # A palavra reservada 'break' quebra o loop se o voto for 0.
  break if voto_atual == 0
  
  # Ruby possui o método .between? para checar intervalos de forma muito natural.
  if voto_atual.between?(1, 6)
    votos[voto_atual] += 1
    total_votos += 1
  else
    puts "ERRO: Valor invalido! Digite um numero entre 1 e 6 (ou 0 para sair)."
  end
end

puts "\n--- RESULTADO FINAL DA ENQUETE ---"

if total_votos > 0
  # O método ljust(20) garante que a string tenha sempre 20 caracteres de largura, alinhando a tabela.
  puts "#{"Sistema Operacional".ljust(20)} | #{"Votos".ljust(7)} | Percentual"
  puts "-" * 49
  
  # O intervalo (1..6) no Ruby inclui tanto o 1 quanto o 6.
  (1..6).each do |i|
    # A conversão para float (.to_f) é necessária antes da divisão.
    percentual = (votos[i].to_f / total_votos) * 100
    
    # A interpolação de strings em Ruby é feita com #{} em vez de f-strings ou printf.
    # %.2f é usado juntamente com o operador % para formatar os decimais.
    percentual_formatado = "%.2f" % percentual
    
    puts "#{sistemas[i].ljust(20)} | #{votos[i].to_s.ljust(7)} | #{percentual_formatado} %"
  end
  
  puts "-" * 49
  puts "Total de votos computados: #{total_votos}"
else
  puts "A enquete foi encerrada sem nenhum voto registrado."
end