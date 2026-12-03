# frozen_string_literal: true

class Rearranger
  OPTIMAL_COLOR_ORDER = [ 'r', 'v', 'b', 'g', 'y', 'o' ].freeze

  attr_reader :input_program

  def initialize(input_program)
    @input_program = input_program
  end

  def rearrange
    OPTIMAL_COLOR_ORDER.reduce(String.new) do |output_program, color|
      next output_program unless OPTIMAL_COLOR_ORDER.include?(color)

      output_program << color * input_program.count(color)
    end
  end
end
