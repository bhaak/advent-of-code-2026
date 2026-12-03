#!/usr/bin/env ruby

require_relative 'test.rb'
require_relative 'test_data.rb'

Point = Data.define(:x, :y)

def parse_string(string)
  points = []
  y = 0
  string.lines.each { |line|
    x = 0
    line.chars.each { |char|
      points << Point.new(x:, y:) if char == '#'
      x += 1
    }
    y += 1
  }
  points
end

assert_equal("parse_string('.#.')", [Point.new(x: 1, y: 0)])
assert_equal("parse_string(\"#\\n..#\\n..#\")",
             [Point.new(x: 0, y: 0),
              Point.new(x: 2, y: 1),

              Point.new(x: 2, y: 2)])

class Array
  def point_exist?(x:, y:)
    self.any? { |point|
      point.x == x && point.y == y
    }
  end
end

assert_equal("parse_string('.').point_exist?(x: 0, y: 0)", false)
assert_equal("parse_string('#').point_exist?(x: 0, y: 0)", true)
assert_equal("parse_string(\"\\n..#\").point_exist?(x: 2, y: 1)", true)

def parse_points(points:)
  x = {}
  y = {}

  points.each { |point|
    x[point.x] ||= []
    y[point.y] ||= []
    x[point.x] << point
    y[point.y] << point
  }

  [x, y]
end

test_points = <<~DATA
parse_points(points: [Point.new(x: 1, y: 0)])
DATA
assert_equal(test_points, [{ 1 => [Point.new(x: 1, y: 0)] },
                           { 0 => [Point.new(x: 1, y: 0)] }])
test_points = <<~DATA
parse_points(points: [
                       Point.new(x: 1, y: 0),
                       Point.new(x: 1, y: 5),
                       Point.new(x: 10, y: 0)
                     ])
DATA
assert_equal(test_points, [{ 1 => [Point.new(x: 1, y: 0),
                                   Point.new(x: 1, y: 5)],
                            10 => [Point.new(x: 10, y: 0)] },
                           { 0 => [Point.new(x: 1, y: 0),
                                   Point.new(x: 10, y: 0)],
                             5 => [Point.new(x: 1, y: 5)] }])

def count_squares(string)
  points = parse_string(string)
  points_x, points_y = parse_points(points:)
  squares = 0
  points.each { |point|
    candidates_x1_y0 = points_x[point.x].select { _1.y > point.y }
    next if candidates_x1_y0.empty?

    candidates_x0_y1 = points_y[point.y].select { _1.x > point.x }
    next if candidates_x0_y1.empty?

    require('pry'); binding.pry if $stdout.tty? # rubocop:disable

    candidates_x1_y0.each { |point_x1_y0|
      candidates_x0_y1.each { |point_x0_y1|
        require('pry'); binding.pry if $stdout.tty? # rubocop:disable
        if points.point_exist?(x: point_x0_y1.x, y: point_x1_y0.y)
          require('pry'); binding.pry if $stdout.tty? # rubocop:disable
          squares += 1
        end
      }
    }
  }

  require('pry'); binding.pry if $stdout.tty? # rubocop:disable
  squares
end

if $PROGRAM_NAME == __FILE__
  assert_equal("count_squares($test_square_1_04)", 1)
  exit 0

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

  data = File.read("03_input.txt", chomp: true)
  puts "result: #{count_squares(data)}"
end
