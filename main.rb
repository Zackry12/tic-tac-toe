require_relative 'lib/player'
require_relative 'lib/board'
require_relative 'lib/game'

board = Board.new((1..9).to_a)
player1 = Player.new("Player 1","X")
player2 = Player.new("Player 2","O")
game = Game.new(player1,player2,board)

game.start
