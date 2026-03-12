require_relative 'player'
require_relative 'board'

class Game
  def initialize(player1, player2, board)
    @player = [player1,player2]
    @board = board
    @current_player_index = 0
  end

  def current_player
    @player[@current_player_index]
  end

  def switch_player
    @current_player_index = 1 - @current_player_index
  end

  def player_choice
    puts "\nPlayer #{current_player.name}'s turn. Type in your position:"
    player_input = gets.to_i
    if @board.size.include?(player_input) == false
      puts "Invalid position. Type again:"
    elsif @player == 1
      @board.size[player_input - 1] = current_player.marker
    else
      @board.size[player_input - 1] = current_player.marker
    end
    switch_player
  end

  def start
    loop do
     @board.display
      player_choice
    end
  end
end