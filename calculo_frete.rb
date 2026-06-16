# Em Ruby, não é obrigatório colocar tudo dentro de classes ou funções logo de início,
# mas é uma excelente prática encapsular o nosso código principal num método (def).
def calcular_frete
  
  # --- ENTRADA DE DADOS ---
  
  # 'print' escreve no ecrã sem quebrar a linha no final (ao contrário do 'puts').
  print "Digite o valor do litro de combustivel (R$): "
  # gets captura o que o utilizador digita.
  # .chomp remove o "Enter" (quebra de linha) invisível que fica no final da digitação.
  # .to_f (to float) converte imediatamente o texto digitado num número decimal.
  valor_litro_combustivel = gets.chomp.to_f

  print "Digite a distancia do frete em quilometros: "
  distancia = gets.chomp.to_f

  print "Digite a quantidade de pecas que serao transportadas: "
  # .to_i (to integer) converte o texto digitado para um número inteiro.
  quantidade_pecas = gets.chomp.to_i

  # 'puts' (put string) imprime o texto e pula automaticamente para a linha de baixo.
  puts "Regioes para frete\n1 - Sul\n2 - Sudeste\n3 - Centro-oeste"
  print "Digite a regiao: "
  regiao = gets.chomp.to_i

  print "Deseja rastreamento (S-Sim e N-Nao)? "
  # .strip remove espaços em branco que o utilizador possa ter digitado por engano.
  # .upcase converte a letra para maiúscula.
  # [0] apanha apenas o primeiro caractere da string (caso o utilizador digite "Sim" em vez de só "S").
  rastreamento = gets.chomp.strip.upcase[0]


  # --- PROCESSAMENTO ---
  
  # Operador Ternário no Ruby: Uma forma elegante de fazer um if/else numa só linha.
  # Se o rastreamento for igual a 'S', recebe 200.00; caso contrário (:), recebe 0.00.
  taxa_rastreamento = (rastreamento == 'S') ? 200.00 : 0.00

  # O cálculo matemático é direto e simples.
  valor_frete_km = distancia * valor_litro_combustivel

  # Inicializamos as variáveis de base e desconto com zero.
  valor_base = 0.0
  desconto = 0.0

  # Estrutura condicional (if / elsif / else)
  if regiao == 1
    valor_base = 1.00
    desconto = 0.10
  elsif regiao == 2 # Atenção: No Ruby escreve-se 'elsif' e não 'else if'
    valor_base = 1.20
    desconto = 0.12
  elsif regiao == 3
    valor_base = 1.30
    desconto = 0.13
  else
    puts "Erro: Opcao de regiao invalida!"
  end

  valor_frete_pecas = 0.0

  # Garante que o cálculo apenas prossegue se uma região válida for inserida
  if valor_base > 0
    
    if quantidade_pecas <= 1000
      # Se for até 1000 peças, não há desconto.
      valor_frete_pecas = quantidade_pecas * valor_base
    else
      # Se passar de 1000 peças, calcula o valor unitário já com o desconto subtraído.
      valor_com_desconto = valor_base - (valor_base * desconto)
      
      # Cobra as primeiras 1000 peças ao valor normal, e as restantes ao valor reduzido.
      valor_frete_pecas = (1000 * valor_base) + ((quantidade_pecas - 1000) * valor_com_desconto)
    end
    
  end

  # Soma final de todas as taxas
  total_frete = taxa_rastreamento + valor_frete_pecas + valor_frete_km


  # --- SAÍDA DE DADOS ---
  
  # Imprime uma linha em branco para separar os dados no terminal
  puts "\n"
  
  # No Ruby, podemos usar a mesma formatação do C (%.2f) em conjunto com o operador '%' 
  # para formatar rapidamente o número para que tenha sempre duas casas decimais.
  puts "Taxa do rastreamento: R$ %.2f" % taxa_rastreamento
  puts "Valor do frete pelas pecas: R$ %.2f" % valor_frete_pecas
  puts "Valor do frete por quilometro: R$ %.2f" % valor_frete_km
  puts "Total do frete: R$ %.2f" % total_frete

# 'end' marca o final do método calcular_frete
end

# Aqui nós invocamos (chamamos) o método que acabámos de criar para o programa começar a correr.
calcular_frete