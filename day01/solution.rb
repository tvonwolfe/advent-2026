id_occurrences = File.readlines('input').map(&:to_i).reduce({}) do |hash, id|
  hash[id] ||= 0
  hash[id] += 1

  hash
end

sorted_ids = id_occurrences.sort_by { |_, count| count }.map(&:first)
puts sorted_ids.last(3).reduce(:*)
puts sorted_ids.first(3).reduce(:*)
