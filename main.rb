#def game_start()
  #puts " #{s1} | #{s2} | #{s3}", "---+---+---", " #{s4} | #{s5} | #{s6}","---+---+---", " #{s7} | #{s8} | #{s9}"
#end

def display_board(board,player)
  board.each_slice(3) do |row|
    puts " #{row.join(' | ')}"
    puts "---+---+---" unless row == board.last(3)
  end
  puts "\nPlayer #{player}'s turn. Type in your position:"
  player_input = gets.to_i
  if board.include?(player_input) == false
    puts "Invalid position. Type again:"
  elsif player == 1
    board[player_input - 1] = "X"
  else
    board[player_input - 1] = "O"
  end
  p board
end

def round_start
  board = (1..9).to_a
  game_ended = false
  round = 0
  player_turn = 1
  until game_ended
    player_turn = 1 if round % 2 == 0
    player_turn = 2 if round % 2 == 1
    display_board(board,player_turn)
    round += 1
  end
end

round_start