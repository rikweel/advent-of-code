barcodes = File.readlines("2026/day-4/input.txt", chomp: true).map { |barcode| barcode.chars}
barcodes_one_line = File.readlines("2026/day-4/input.txt", chomp: true).join

def min_instructions(barcode)
  (1..barcode.length).find do |p|
    slots = Array.new(p)
    barcode.each_with_index.all? do |char, i|
      next true if char == "?"
      slots[i % p] ||= char
      slots[i % p] == char
    end
  end
end

def tally_min_instructions(barcodes)
  barcodes.sum { min_instructions(_1) }
end

def test_min_instructions
  test_cases = [
    { barcode: "o??v???y", expected: 5 },
    { barcode: "??bg?v??", expected: 4 },
    { barcode: "??b?????", expected: 1 },
    { barcode: "???",      expected: 1 },
    { barcode: "gbgbgbgbgbgbg", expected: 2 }
  ]

  test_cases.each do |test_case|
    result = min_instructions(test_case[:barcode].chars)

    if result == test_case[:expected]
      puts "PASS: #{test_case[:barcode]}"
    else
      puts "FAIL: #{test_case[:barcode]} (expected #{test_case[:expected]}, got #{result})"
    end
  end
end

p min_instructions(barcodes_one_line.chars)