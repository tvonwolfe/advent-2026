# frozen_string_literal: true

class Robot
  COLORS = ['r', 'o', 'y', 'g', 'b', 'v'].freeze
  COLOR_POSITIONS = COLORS.each_with_index.reduce({}) do |hash, (color, index)|
    hash[color] = index + 1
    hash
  end.freeze

  attr_reader :program

  def initialize(program)
    @program = program
    @pos = 1
  end

  def execute
    program.each_char.reduce(0) do |distance, color|
      next distance unless COLORS.include?(color)

      distance += advance_to(color)
    end
  end

  private

  def advance_to(color)
    next_pos = COLOR_POSITIONS[color]

    distance = if next_pos < pos
      COLORS.size - (pos - next_pos)
    elsif next_pos > pos
      next_pos - pos
    else
      # next_pos == pos
      COLORS.size
    end

    self.pos = next_pos
    distance
  end

  attr_accessor :pos
end

