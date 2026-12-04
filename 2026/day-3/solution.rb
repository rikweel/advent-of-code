require 'set'

input = File.readlines("2026/day-3/input.txt", chomp: true).map(&:chars)
POINTS = input.each_with_index.flat_map { |row, y|
  row.each_index.select { |x| row[x] == '#' }.map { |x| [x, y] }
}
POINT_SET = POINTS.to_set

def count_axis_alligned_squares
  squares = 0
  n = POINTS.size

  (0...n).each do |i|
    (i + 1...n).each do |j|
      x1, y1 = POINTS[i]
      x2, y2 = POINTS[j]
      next if x1 == x2 || y1 == y2
      next unless (x1 - x2).abs == (y1 - y2).abs
      
      if POINT_SET.include?([x1, y2]) && POINT_SET.include?([x2, y1])
        puts "x1, y1: #{x1},#{y1}. x2, y2: #{x2},#{y2}"
        squares += 1
      end
    end
  end

  squares / 2
end

def count_axis_alligned_and_rotated_squares
  squares = 0
  n = POINTS.size

  (0...n).each do |i|
    (i + 1...n).each do |j|
        x1, y1 = POINTS[i]
        x2, y2 = POINTS[j]
        next if [x1, y1] == [x2, y2]
      
        dx = x2 - x1
        dy = y2 - y1   

        c = [x2 - dy, y2 + dx]
        d = [x1 - dy, y1 + dx]
      
      if POINT_SET.include?(c) && POINT_SET.include?(d)
        puts "x1, y1: #{x1},#{y1}. x2, y2: #{x2},#{y2}"
        squares += 1
      end
    end
  end

  squares / 2
end

puts count_axis_alligned_and_rotated_squares