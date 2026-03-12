class Board
  attr_reader :size

  WIN_COMBINATIONS = [
    [0,1,2],
    [3,4,5],
    [6,7,8],
    [0,3,6],
    [1,4,7],
    [2,5,8],
    [0,4,8],
    [2,4,6]
  ]

  def initialize(size)
    @size = size
  end

  def display
    @size.each_slice(3) do |row|
      puts " #{row.join(' | ')}"
      puts "---+---+---" unless row == @size.last(3)
    end
  end
end