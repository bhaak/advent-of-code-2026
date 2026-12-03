#!/usr/bin/env ruby

require_relative 'test.rb'
require_relative 'test_data.rb'

Point = Data.define(:x, :y)

class Grid
  def initialize(x:, y:)
    @grid = Array.new(y) { Array.new(x) { false } }
  end

  def size
    @grid.size
  end

  def set(x, y)
    @grid[y][x] = true
    self
  end

  def get(x, y)
    return false if @grid[y].nil?
    @grid[y][x]
  end

  def to_s
    @grid.inspect
  end
end

assert_equal("Grid.new(x: 2, y: 2).get(1, 1)", false)
assert_equal("Grid.new(x: 2, y: 2).set(0, 1).get(0, 1)", true)

def parse_string(string)
  lines = string.lines
  grid = Grid.new(x: lines.first.strip.length, y: lines.size)

  y = 0
  string.lines.each { |line|
    x = 0
    line.strip.chars.each { |char|
      grid.set(x, y) if (char == '#')
      x += 1
    }
    y += 1
  }
  grid
end

assert_equal("parse_string('.#.').to_s", [[false, true, false]].to_s)
assert_equal("parse_string(\"#..\\n..#\\n..#\").to_s",
             [[true, false, false],
              [false, false, true],
              [false, false, true]].to_s)

assert_equal("parse_string('.').get(0, 0)", false)
assert_equal("parse_string('#').get(0, 0)", true)
assert_equal("parse_string(\"...\\n..#\").get(2, 1)", true)

def count_squares(string)
  grid = parse_string(string)

  squares = 0
  grid.size.times { |x0|
    grid.size.times { |y0|
      next unless grid.get(x0, y0)

      (x0 + 1..grid.size + 1).each { |x1|
        next unless grid.get(x1, y0)

        y1 = y0 + (x1 - x0)
        if grid.get(x0, y1) && grid.get(x1, y1)
          squares += 1
        end
      }
    }
  }

  squares
end

if $PROGRAM_NAME == __FILE__
  assert_equal("count_squares($test_square_0_01)", 0)
  assert_equal("count_squares($test_square_1_01)", 1)
  assert_equal("count_squares($test_square_1_02)", 1)
  assert_equal("count_squares($test_square_1_03)", 1)
  assert_equal("count_squares($test_square_1_04)", 1)
  assert_equal("count_squares($test_square_1_05)", 1)
  assert_equal("count_squares($test_square_2_01)", 2)
  assert_equal("count_squares($test_square_2_02)", 2)
  assert_equal("count_squares($test_square_2_03)", 2)
  assert_equal("count_squares($test_square_2_04)", 2)
  assert_equal("count_squares($test_square_5_01)", 5)
  assert_equal("count_squares($test_square_30_01)", 30)

  assert_equal("count_squares($test_square_rotated_1_01)", 1)
  assert_equal("count_squares($test_square_rotated_1_02)", 1)
  assert_equal("count_squares($test_square_rotated_1_03)", 1)
  assert_equal("count_squares($test_square_rotated_1_04)", 5)
  assert_equal("count_squares($test_square_rotated_5_01)", 5)
  assert_equal("count_squares($test_square_rotated_6_01)", 6)
  assert_equal("count_squares($test_square_rotated_6_02)", 6)
  assert_equal("count_squares($test_square_rotated_196_01)", 196)

  data = File.read("03_input.txt", chomp: true)
  puts "result: #{count_squares(data)}"
end
