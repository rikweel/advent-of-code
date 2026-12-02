counts = File.readlines("2026/day-1/input.txt", chomp: true).map {Integer(it) }.tally

most_common_ids = counts.max_by(3) { |id, count| count }.map(&:first)
rarest_ids = counts.min_by(3) { |id, count| count }.map(&:first)

# Swap most common and rarest for part 1 and 2
puts rarest_ids.inject(:*)