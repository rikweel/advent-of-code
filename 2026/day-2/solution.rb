program = File.read("2026/day-2/input.txt").chars
PATTERN = Hash["r", 0, "o", 1, "y", 2, "g", 3, "b", 4, "v", 5]
ORDER = %w[r v b g y o]
RANK  = ORDER.each_with_index.to_h
steps = 0

def distance(from, to)
  if from == to 
    6
  else
    (to - from) % PATTERN.size
  end
end

sorted_program = program.sort_by { |char| RANK.fetch(char) }

steps += distance(PATTERN.fetch("r"), PATTERN.fetch(sorted_program[0]))
sorted_program.each_cons(2) { |current_step, next_step| steps += distance(PATTERN.fetch(current_step), PATTERN.fetch(next_step)) }

puts steps
