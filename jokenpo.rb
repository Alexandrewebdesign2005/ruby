# Definimos o método principal do jogo
def jogar_jokenpo
  # Criamos o vetor (array) com as opções. O índice 0 continua vazio.
  opcoes = ["", "Pedra", "Papel", "Tesoura"]

  # --- ENTRADA DE DADOS E MENU ---
  puts "==================================="
  puts "   JOGO: PEDRA, PAPEL E TESOURA"
  puts "==================================="
  puts "Escolha sua arma:"
  puts "1 - Pedra\n2 - Papel\n3 - Tesoura"
  puts "-----------------------------------"
  print "Digite o numero da sua jogada: "

  # gets lê o teclado, chomp remove o "Enter", to_i converte para número inteiro
  jogada_usuario = gets.chomp.to_i

  # Validação de segurança
  if jogada_usuario < 1 || jogada_usuario > 3
    puts "\nERRO: Jogada invalida. Reinicie o jogo e escolha 1, 2 ou 3."
    return # Sai do método imediatamente
  end

  # --- PROCESSAMENTO: A JOGADA DO COMPUTADOR ---
  # O método rand(1..3) do Ruby já gera um número aleatório entre 1 e 3. Simples e direto!
  jogada_computador = rand(1..3)

  # --- EXIBIÇÃO DAS ESCOLHAS ---
  puts "\n>>> RESULTADOS:"
  # A interpolação #{} injeta o valor da variável diretamente dentro do texto
  puts "Voce escolheu: #{opcoes[jogada_usuario]}"
  puts "O Computador escolheu: #{opcoes[jogada_computador]}\n\n"

  # --- LÓGICA DO VENCEDOR (Regras de Negócio) ---
  if jogada_usuario == jogada_computador
    puts "--- DEU EMPATE! Ninguem se machucou. ---"
  elsif (jogada_usuario == 1 && jogada_computador == 3) || # Pedra amassa Tesoura
        (jogada_usuario == 2 && jogada_computador == 1) || # Papel embrulha Pedra
        (jogada_usuario == 3 && jogada_computador == 2)    # Tesoura corta Papel
    puts "--- PARABENS! VOCE VENCEU! ---"
  else
    puts "--- O COMPUTADOR VENCEU! Mais sorte na proxima vez. ---"
  end

  puts "==================================="
end

# Invoca o método para o programa rodar
jogar_jokenpo