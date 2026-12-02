#!/usr/bin/env ruby

require_relative 'test.rb'

WEIGHTS = 'roygbvroygbv'

# implicit starting point at r
$steps = {}
WEIGHTS[0..5].chars.each do |w1|
  WEIGHTS[1..-1].chars.each do |w2|
    $steps[w1] ||= {}
    offset = WEIGHTS.index(w1)
    $steps[w1][w2] = WEIGHTS[(offset + 1)..(offset + 6)].index(w2) + 1
  end
end

def distance(program)
  position = 'r'
  sum = 0
  program.strip.chars.each do |b|
    index = $steps[position][b]
    sum += index
    position = b
  end

  sum
end

assert_equal("distance(o) = 1", 1, distance("o"))
assert_equal("distance(y) = 2", 2, distance("y"))
assert_equal('distance(g) = 3', 3, distance('g'))
assert_equal('distance(b) = 4', 4, distance('b'))
assert_equal('distance(v) = 5', 5, distance('v'))
assert_equal('distance(r) = 6', 6, distance('r'))
assert_equal('distance(rr) = 12', 12, distance('rr'))

if $PROGRAM_NAME == __FILE__
  route = File.read("02_input", chomp: true)

  assert_equal("distance(roygbv) = 11", 11, distance("roygbv"))
  assert_equal("distance(vbgyor) = 30", 30, distance("vbgyor"))
  assert_equal("distance(vvvvvv) = 35", 35, distance("vvvvvv"))

  assert_equal("distance(o) = 1", 1, distance("o"))
  assert_equal("distance(ob) = 4", 4, distance("ob"))
  assert_equal("distance(obb) = 10", 10, distance("obb"))
  assert_equal("distance(obbv) = 11", 11, distance("obbv"))
  assert_equal("distance(obbv) = 11", 11, distance("obbv"))
  assert_equal("distance(obbvb) = 16", 16, distance("obbvb"))

  puts "result: #{distance(route)}"
end
