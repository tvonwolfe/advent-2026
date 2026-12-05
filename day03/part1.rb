# frozen_string_literal: true

Point = Data.define(:x, :y)

square_tops = []
square_count = 0

File.readlines('input').map(&:strip).each_with_index do |line, row_index|
  trees_in_row = line.chars.each_with_index.reduce([]) do |points, (char, col_index)|
    next points unless char == "#"

    points << Point.new(x: col_index, y: row_index)
    points
  end

  next unless trees_in_row.size > 1

  trees_in_row.each_with_index do |point, index|
    pairs = []
    trees_in_row[(index+1)..].each do |other_point|
      matching_top = square_tops.find do |top_pair|
        top_first, top_second = top_pair
        top_first.x == point.x && top_second.x == other_point.x &&
          (point.y - top_first.y) == (other_point.x - point.x)
      end

      square_count += 1 unless matching_top.nil?
      pairs << [point, other_point]
    end

    square_tops += pairs
  end
end

puts square_count
