#!/usr/bin/env ruby

require_relative '06_1.rb'

class Grid
  def calculate_coordinates(x:, y:, distance:, coordinates: {})
    # calculate coordinates upto max distance

    for i in 0..distance do
      for j in 0..distance do
        coordinates[[x + i, y + j]] = i + j
        coordinates[[x - i, y - j]] = i + j
        coordinates[[x + i, y - j]] = i + j
        coordinates[[x - i, y + j]] = i + j
      end
    end
    coordinates.select { |_, dist| dist == distance }.keys.sort.uniq
  end
end


expected = [
  [0, 2], [1, 1], [2, 0],
  [0, -2], [-1, -1], [-2, 0],
  [0, -2], [1, -1], [2, 0],
  [0, 2], [-1, 1], [-2, 0],
]
assert_equal("$test_grid.calculate_coordinates(x: 0, y: 0, distance: 2)", expected.sort.uniq)

def write_html(c1, c2, c3)
  file = File.open('06.html', 'w+')

  css = <<~CSS
  <style>
    body {
      background-color: black;
      color: white;
    }
    span {
      width: 1ex;
      height: 1ex;
      display: inline-block;
    }
    .c0 { background-color: rgb( 20%,  20%,  20%) }
    .c1 { background-color: rgb(100%,   0%,   0%) }
    .c2 { background-color: rgb(  0%,  80%,   0%) }
    .c3 { background-color: rgb( 30%,  30%, 100%) }
    .c123 { background-color: rgb( 90%, 90%, 90%) }
  </style>
  CSS
  file.write(css)

  max_x = (c1.map(&:first) + c2.map(&:first) + c3.map(&:first)).max
  max_y = (c1.map(&:last) + c2.map(&:last) + c3.map(&:last)).max

  for y in 0..max_y
    file.puts "<div>"
    for x in 0..max_x
      coordinates = [x, y]
      klass = :c0
      klass = :c1 if c1.include?(coordinates)
      klass = :c2 if c2.include?(coordinates)
      klass = :c3 if c3.include?(coordinates)
      klass = :c123 if c1.include?(coordinates) && c2.include?(coordinates) && c3.include?(coordinates)
      klass = :c123 if coordinates == [47, 30]
      klass = :c123 if coordinates == [29, 59]
      klass = :c123 if coordinates == [56, 35]
      file.puts "<span class='#{klass}'> </span>"
    end
    file.puts "</div>"
  end

ensure
  file.close
end


if $PROGRAM_NAME == __FILE__
  data = File.read("06_input.txt", chomp: true)
  $grid = Grid.new(edges: parse(data))

  # The light with ID 1 goes at coordinates 47,30.
  assert_equal("$grid.calculate_distances(from: 1)[2026]", 38)
  c1 = $grid.calculate_coordinates(x: 47, y: 30, distance: 38)
  # The light with ID 2 goes at coordinates 29,59.
  assert_equal("$grid.calculate_distances(from: 2)[2026]", 9)
  c2 = $grid.calculate_coordinates(x: 29, y: 59, distance: 9)
  # The light with ID 3 goes at coordinates 56,35.
  assert_equal("$grid.calculate_distances(from: 3)[2026]", 42)
  c3 = $grid.calculate_coordinates(x: 56, y: 35, distance: 42)

  write_html(c1, c2, c3)

  c = (c1 & c2 & c3)
  puts "Result: #{c[c.size / 2]}"
end
