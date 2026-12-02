program = File.read("2026/day-2/input.txt").chars
pattern = {r: 0, o: 1, y:2, g: 3, b: 4, v: 5}
steps = []

def calculate_distance_to_next_step(current_step, next_step)
  if pattern[:current_step] < pattern[:next_step] 
    steps << pattern[:next_step] - pattern[:current_step]
  end
end

puts program

