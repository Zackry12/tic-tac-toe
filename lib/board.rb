class Board
  attr_reader :size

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