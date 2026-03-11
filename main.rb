#def game_start()
  #puts " #{s1} | #{s2} | #{s3}", "---+---+---", " #{s4} | #{s5} | #{s6}","---+---+---", " #{s7} | #{s8} | #{s9}"
#end
board = (1..9).to_a

def display_board(board)
  board.each_slice(3) do |row|
    puts " #{row.join(' | ')}"
    puts "---+---+---" unless row == board.last(3)
  end
end

display_board(board)