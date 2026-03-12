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
    puts "\n#{current_player.name}'s turn. Type in your position:"
    player_input = gets.to_i
    until @board.size.include?(player_input)
      puts "Invalid position. Type again:"
      player_input = gets.to_i
    end
    if @player == 1
      @board.size[player_input - 1] = current_player.marker
    else
      @board.size[player_input - 1] = current_player.marker
    end
  end

  def game_ended?
    Board::WIN_COMBINATIONS.any? do |combo|
      combo.all?{|idx|@board.size[idx] == current_player.marker}
    end
  end

  def start
     until game_ended?
      @board.display
      player_choice
      unless game_ended?
        switch_player
      end
    end
    puts "#{current_player.name} wins!"
  end
end